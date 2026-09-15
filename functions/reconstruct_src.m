function [HeadModel,Sc_timeseries]=reconstruct_src(EEG1,Cond,InvMeth,noisecov,datacov,atlas,ScoutFunction,FileHead,FileCortex,FileInner,FileOuter)
% FieldTrip-based source reconstruction. Brainstorm/OpenMEEG are not required.
rootDir=getappdata(0,'EEGLINK_ROOT');
if isempty(rootDir) || ~isfolder(rootDir), rootDir=fileparts(fileparts(mfilename('fullpath'))); end
inverseDir=fullfile(rootDir,'data','Inverse');
if ~isfolder(inverseDir), error('EEGLINK:MissingInverseData','Missing folder: %s',inverseDir); end

eeglink_source_progress('start',0.03,'Preparing FieldTrip and source-reconstruction inputs...');

[ftOk,ftMsg]=eeglink_prepare_fieldtrip(true);
if ~ftOk, error('EEGLINK:FieldTripSetup','%s',ftMsg); end

FileHead=local_abs(FileHead,rootDir); FileCortex=local_abs(FileCortex,rootDir);
FileInner=local_abs(FileInner,rootDir); FileOuter=local_abs(FileOuter,rootDir);

switch atlas
    case 1, A=load(fullfile(inverseDir,'scout_Desikan-Killiany_68.mat'));
    case 2, A=load(fullfile(inverseDir,'scout_Destrieux_148.mat'));
    case 3, A=load(fullfile(inverseDir,'scout_Braintomme_210.mat'));
    otherwise, error('EEGLINK:Atlas','Unknown atlas.');
end
Scouts=A.Scouts;

disp('Reconstruct sources === 1/4 Electrode alignment');
disp('  Aligning EEG electrodes to template scalp...');
eeglink_source_progress('update',0.12,'1/4  Aligning EEG electrodes to the template scalp...');

types=string({EEG1.chanlocs.type});
ieeg=find(types=="" | strcmpi(types,"EEG"));
if isempty(ieeg), ieeg=1:numel(EEG1.chanlocs); end
labels=cellstr(string({EEG1.chanlocs(ieeg).labels}));

Loc=zeros(numel(ieeg),3);
for ii=1:numel(ieeg)
    c=EEG1.chanlocs(ieeg(ii)); Loc(ii,:)=[double(c.X) double(c.Y) double(c.Z)];
end
rad=vecnorm(Loc,2,2); rad=rad(isfinite(rad));
if ~isempty(rad) && median(rad)>2, Loc=Loc/1000; end

H=load(FileHead,'Vertices','Faces'); O=load(FileOuter,'Vertices','Faces');
I=load(FileInner,'Vertices','Faces'); C=load(FileCortex,'Vertices','Faces','VertNormals');

ChanLoc=eeglink_project_to_scalp(Loc,H.Vertices);
elec=[]; elec.label=labels(:); elec.elecpos=ChanLoc; elec.chanpos=ChanLoc; elec.unit='m';

disp('Reconstruct sources === 2/4 FieldTrip BEM + leadfield');
disp('  Computing FieldTrip BEM head model...');
eeglink_source_progress('update',0.28,'2/4  Computing the FieldTrip BEM head model...');

mesh(1).pos=double(I.Vertices); mesh(1).tri=double(I.Faces);
mesh(2).pos=double(O.Vertices); mesh(2).tri=double(O.Faces);
mesh(3).pos=double(H.Vertices); mesh(3).tri=double(H.Faces);
for k=1:3
    if min(mesh(k).tri(:))==0, mesh(k).tri=mesh(k).tri+1; end
    mesh(k).unit='m';
end
cfg=[]; cfg.method='bemcp';
if nargin>=2 && numel(Cond)>=3
    % EEGLINK UI stores [scalp skull brain], while the nested BEM meshes are
    % [inner-skull/brain outer-skull scalp]. Reorder accordingly.
    Cond=double(Cond(:)');
    cfg.conductivity=[Cond(3) Cond(2) Cond(1)];
else
    cfg.conductivity=[0.33 0.0042 0.33];
end
headmodel=ft_prepare_headmodel(cfg,mesh);
eeglink_source_progress('update',0.40,'2/4  Computing the cortical leadfield (this can take several minutes)...');
headmodel=ft_convert_units(headmodel,'m');

vertices=double(C.Vertices);
if isfield(C,'VertNormals') && ~isempty(C.VertNormals), normals=double(C.VertNormals);
else, normals=local_vertex_normals(vertices,double(C.Faces)); end
normals=normals./max(vecnorm(normals,2,2),eps);

if strcmp(ScoutFunction,'none')
    sourceIdx=arrayfun(@(x) double(x.Seed),Scouts);
    sourceIdx=sourceIdx(sourceIdx>=1 & sourceIdx<=size(vertices,1));
else
    sourceIdx=1:size(vertices,1);
end

cfg=[]; cfg.elec=elec; cfg.channel=elec.label;
cfg.sourcemodel.pos=vertices(sourceIdx,:); cfg.sourcemodel.inside=true(numel(sourceIdx),1);
cfg.headmodel=headmodel; cfg.reducerank=3; cfg.normalize='no';
leadfield=ft_prepare_leadfield(cfg);
eeglink_source_progress('update',0.72,'2/4  Leadfield computed. Preparing the inverse model...');

nSrc=numel(sourceIdx); L=zeros(numel(ieeg),nSrc);
for i=1:nSrc
    Li=leadfield.leadfield{i}; if isempty(Li), continue; end
    L(:,i)=Li*normals(sourceIdx(i),:)';
end

Rref=eye(size(L,1))-ones(size(L,1))/size(L,1);
L=Rref*L; data=Rref*double(EEG1.data(ieeg,:));
noisecov=local_cov_subset(noisecov,ieeg,size(data,1));
datacov=local_cov_subset(datacov,ieeg,size(data,1));

disp('Reconstruct sources === 3/4 Inverse solution');
disp('  Solving inverse problem...');
eeglink_source_progress('update',0.80,'3/4  Solving the inverse problem...');
[~,W]=eeglink_inverse_solution(L,data,InvMeth,noisecov,datacov,false);

HeadModel=struct('type','EEGLINK-FieldTrip-BEMCP','Gain',L, ...
    'GridLoc',vertices(sourceIdx,:),'GridOrient',normals(sourceIdx,:), ...
    'SourceIndices',sourceIdx(:),'ChannelLabels',{elec.label}, ...
    'ElectrodePositions',elec.elecpos,'FieldTripHeadModel',headmodel, ...
    'InverseMethod',InvMeth,'ImagingKernel',W,'Atlas',atlas);

disp('Reconstruct sources === 4/4 Atlas time series');
disp('  Extracting atlas/scout time series...');
eeglink_source_progress('update',0.92,'4/4  Extracting atlas/scout time series...');
if strcmp(ScoutFunction,'none')
    % In "none" mode sourceIdx contains atlas seeds only, so this stays small.
    Sc_timeseries=W*data;
else
    % Avoid allocating an enormous nSource-by-nSample matrix.
    Sc_timeseries=eeglink_extract_scouts_from_kernel(W,data,Scouts,sourceIdx,ScoutFunction);
end
eeglink_source_progress('done',1.0,'Source reconstruction complete.');
disp('Reconstruct sources === Done');
end

function p=local_abs(p,rootDir)
if isstring(p), p=char(p); end
if isempty(p), return; end
if ~isfile(p)
    q=fullfile(rootDir,p); if isfile(q), p=q; end
end
end
function C=local_cov_subset(C,idx,n)
if isempty(C) || ~ismatrix(C), C=eye(n); return; end
C=double(C);
if all(size(C)==[n n]), return; end
if size(C,1)>=max(idx) && size(C,2)>=max(idx), C=C(idx,idx); else, C=eye(n); end
end
function N=local_vertex_normals(V,F)
if min(F(:))==0, F=F+1; end
N=zeros(size(V));
for i=1:size(F,1)
    a=F(i,1); b=F(i,2); c=F(i,3);
    fn=cross(V(b,:)-V(a,:),V(c,:)-V(a,:));
    N([a b c],:)=N([a b c],:)+fn;
end
N=N./max(vecnorm(N,2,2),eps);
end
