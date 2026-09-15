function [Sc_timeseries]=reconstruct_src_withheadmodel(EEG1,HeadModel,InvMeth,noisecov,datacov,atlas,ScoutFunction,FileHead,FileCortex,FileInner,FileOuter)
rootDir=getappdata(0,'EEGLINK_ROOT');
if isempty(rootDir) || ~isfolder(rootDir), rootDir=fileparts(fileparts(mfilename('fullpath'))); end
inverseDir=fullfile(rootDir,'data','Inverse');
eeglink_source_progress('start',0.18,'Using the cached FieldTrip head model...');

if ~isstruct(HeadModel) || ~isfield(HeadModel,'Gain') || ~isfield(HeadModel,'SourceIndices') || ~isfield(HeadModel,'ChannelLabels')
    error('EEGLINK:LegacyHeadModel',['The cached source model was created by the old Brainstorm pipeline. ' ...
        'Please recompute Source Reconstruction once with Pass 24.']);
end

curLabels=string({EEG1.chanlocs.labels}); modelLabels=string(HeadModel.ChannelLabels);
[tf,loc]=ismember(lower(modelLabels),lower(curLabels));
if ~all(tf), error('EEGLINK:ChannelMismatch','Current EEG channels do not match the cached source model.'); end

data=double(EEG1.data(loc,:)); L=double(HeadModel.Gain);
Rref=eye(size(data,1))-ones(size(data,1))/size(data,1); data=Rref*data;
noisecov=local_cov(noisecov,loc,size(data,1)); datacov=local_cov(datacov,loc,size(data,1));
eeglink_source_progress('update',0.55,'Solving inverse problem with cached leadfield...');
[~,W]=eeglink_inverse_solution(L,data,InvMeth,noisecov,datacov,false);

switch atlas
    case 1, A=load(fullfile(inverseDir,'scout_Desikan-Killiany_68.mat'));
    case 2, A=load(fullfile(inverseDir,'scout_Destrieux_148.mat'));
    case 3, A=load(fullfile(inverseDir,'scout_Braintomme_210.mat'));
end
eeglink_source_progress('update',0.82,'Extracting atlas/scout time series...');
if strcmp(ScoutFunction,'none')
    Sc_timeseries=W*data;
else
    Sc_timeseries=eeglink_extract_scouts_from_kernel(W,data,A.Scouts,HeadModel.SourceIndices,ScoutFunction);
end
eeglink_source_progress('done',1.0,'Source reconstruction complete.');
end
function C=local_cov(C,idx,n)
if isempty(C) || ~ismatrix(C), C=eye(n); return; end
C=double(C);
if all(size(C)==[n n]), return; end
if size(C,1)>=max(idx) && size(C,2)>=max(idx), C=C(idx,idx); else, C=eye(n); end
end
