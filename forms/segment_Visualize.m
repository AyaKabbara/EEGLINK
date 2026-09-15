function varargout = segment_Visualize(varargin)
% SEGMENT_VISUALIZE Publication-style viewer for EEGLINK Brain Network States.
% Displays the categorical state sequence and allows inspection of each
% recurrent connectivity centroid as an ROI-to-ROI network.

gui_Singleton = 1;
gui_State = struct('gui_Name',mfilename, ...
    'gui_Singleton',gui_Singleton, ...
    'gui_OpeningFcn',@segment_Visualize_OpeningFcn, ...
    'gui_OutputFcn',@segment_Visualize_OutputFcn, ...
    'gui_LayoutFcn',[], ...
    'gui_Callback',[]);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end
if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State,varargin{:});
else
    gui_mainfcn(gui_State,varargin{:});
end
end

function segment_Visualize_OpeningFcn(hObject,~,handles,varargin)
labels = double(varargin{1}(:)');
maps = varargin{2};
if numel(varargin) >= 3, numberEpochsG1 = varargin{3}; else, numberEpochsG1 = 0; end
N = size(maps,2);

try, delete(allchild(hObject)); catch, end
set(hObject,'Name','EEGLINK - Brain Network States Results', ...
    'NumberTitle','off','MenuBar','none','ToolBar','none', ...
    'Color',[0.965 0.975 0.988],'WindowStyle','normal', ...
    'Units','pixels','Position',[180 120 1120 650]);
movegui(hObject,'center');

navy = [0.055 0.16 0.29];
muted = [0.36 0.43 0.52];
card = [1 1 1];
linec = [0.84 0.88 0.92];

% Header
hdr=uipanel('Parent',hObject,'Units','normalized','Position',[0 0.865 1 0.135], ...
    'BackgroundColor',navy,'BorderType','none');
uicontrol('Parent',hdr,'Style','text','Units','normalized', ...
    'Position',[0.045 0.42 0.70 0.45],'String','Brain Network States', ...
    'HorizontalAlignment','left','FontName','Segoe UI','FontSize',20, ...
    'FontWeight','bold','ForegroundColor',[1 1 1],'BackgroundColor',navy);
uicontrol('Parent',hdr,'Style','text','Units','normalized', ...
    'Position',[0.047 0.10 0.82 0.30], ...
    'String','Recurrent connectivity patterns extracted from time-resolved functional networks', ...
    'HorizontalAlignment','left','FontName','Segoe UI','FontSize',10.5, ...
    'ForegroundColor',[0.82 0.88 0.95],'BackgroundColor',navy);

% Sequence card. IMPORTANT: axes is parented to this panel so it cannot be
% hidden behind the white uipanel on MATLAB/Windows high-DPI displays.
seqPanel=uipanel('Parent',hObject,'Units','normalized','Position',[0.045 0.38 0.91 0.43], ...
    'BackgroundColor',card,'BorderType','line','BorderColor',linec);
uicontrol('Parent',seqPanel,'Style','text','Units','normalized', ...
    'Position',[0.035 0.82 0.55 0.10],'String','State sequence across dynamic windows', ...
    'HorizontalAlignment','left','FontName','Segoe UI','FontSize',12.5, ...
    'FontWeight','bold','ForegroundColor',navy,'BackgroundColor',card);
subtitle = sprintf('%d windows   |   %d network states',numel(labels),N);
uicontrol('Parent',seqPanel,'Style','text','Units','normalized', ...
    'Position',[0.035 0.70 0.55 0.09],'String',subtitle, ...
    'HorizontalAlignment','left','FontName','Segoe UI','FontSize',9.5, ...
    'ForegroundColor',muted,'BackgroundColor',card);

ax = axes('Parent',seqPanel,'Units','normalized','Position',[0.04 0.18 0.82 0.40]);
seqImg = repmat(labels,22,1);
imagesc(ax,seqImg);
set(ax,'YTick',[],'Box','on','FontName','Segoe UI','FontSize',9.5, ...
    'TickDir','out','Color',card,'XColor',[0.25 0.30 0.36], ...
    'YColor',[0.84 0.88 0.92],'LineWidth',0.8,'Layer','top');
xlim(ax,[0.5 numel(labels)+0.5]);
if numel(labels) > 1
    xt = unique(round(linspace(1,numel(labels),7)));
    set(ax,'XTick',xt,'XTickLabel',string(xt));
end
xlabel(ax,'Dynamic window','FontName','Segoe UI','FontSize',10);
stateCmap = lines(max(N,1));
colormap(ax,stateCmap);
caxis(ax,[0.5 max(N,1)+0.5]);
cb = colorbar(ax,'eastoutside');
cb.Ticks = 1:N;
cb.TickLabels = compose('S%d',1:N);
cb.FontName = 'Segoe UI'; cb.FontSize = 9;
cb.Label.String = 'State';
cb.Label.FontName = 'Segoe UI';
if numberEpochsG1 > 0 && numberEpochsG1 < numel(labels)
    hold(ax,'on');
    xline(ax,numberEpochsG1,'--','Group boundary','Color',[0.78 0.20 0.20], ...
        'LineWidth',1.3,'LabelVerticalAlignment','middle');
end

% State inspection card
statePanel=uipanel('Parent',hObject,'Units','normalized','Position',[0.045 0.08 0.91 0.245], ...
    'BackgroundColor',card,'BorderType','line','BorderColor',linec);
uicontrol('Parent',statePanel,'Style','text','Units','normalized', ...
    'Position',[0.035 0.68 0.55 0.18],'String','Inspect a recurrent network state', ...
    'HorizontalAlignment','left','FontName','Segoe UI','FontSize',12.5, ...
    'FontWeight','bold','ForegroundColor',navy,'BackgroundColor',card);
uicontrol('Parent',statePanel,'Style','text','Units','normalized', ...
    'Position',[0.035 0.51 0.80 0.14], ...
    'String','Select a state to open its connectivity pattern in the EEGLINK network viewer.', ...
    'HorizontalAlignment','left','FontName','Segoe UI','FontSize',9.5, ...
    'ForegroundColor',muted,'BackgroundColor',card);

setappdata(hObject,'EEGLINK_BNS_MAPS',maps);
setappdata(hObject,'EEGLINK_BNS_NSTATES',N);

left = 0.035; right = 0.965; gap = 0.014;
buttonW = min(0.16,(right-left-gap*(N-1))/max(N,1));
for i=1:N
    xpos = left + (i-1)*(buttonW+gap);
    RGB = stateCmap(i,:);
    txtcol = [0 0 0];
    if mean(RGB) < 0.42, txtcol = [1 1 1]; end
    uicontrol('Parent',statePanel,'Style','pushbutton','Units','normalized', ...
        'Position',[xpos 0.16 buttonW 0.25], ...
        'String',sprintf('State %d',i),'FontName','Segoe UI','FontSize',10.5, ...
        'FontWeight','bold','BackgroundColor',RGB,'ForegroundColor',txtcol, ...
        'UserData',i,'Callback',@pushB);
end

handles.output = hObject;
guidata(hObject,handles);
set(hObject,'Visible','on');
end

function pushB(source,~)
fig = ancestor(source,'figure');
maps = getappdata(fig,'EEGLINK_BNS_MAPS');
numberState = get(source,'UserData');
edgeVector = double(maps(:,numberState));

[map_todisplay,nscouts] = eeglink_bns_vector_to_matrix(edgeVector);
[scout_labels,scout_mni,Surfmatrix] = eeglink_load_atlas_visualization(nscouts);

map_todisplay = ThreshMat(map_todisplay,10);
hFig = figure('Name',sprintf('EEGLINK - Brain Network State %d',numberState), ...
    'NumberTitle','off','Color','w');
movegui(hFig,'center');
go_view_brainnetviewer_eeg(map_todisplay,'thresh_abs',0,0,scout_labels,scout_mni,Surfmatrix);
end

function [A,n] = eeglink_bns_vector_to_matrix(v)
L = numel(v);
nTri = (1 + sqrt(1 + 8*L))/2;
if abs(nTri-round(nTri)) < 1e-10
    n = round(nTri);
    A = zeros(n,n);
    mask = triu(true(n),1);
    A(mask) = v(:);
    A = A + A.';
    return;
end
nSq = sqrt(L);
if abs(nSq-round(nSq)) < 1e-10
    n = round(nSq);
    A = reshape(v,n,n);
    A = (A + A.')/2;
    return;
end
error('EEGLINK:BNSMapSize', ...
    'Cannot infer ROI count from %d state features. Expected N(N-1)/2 unique edges or N^2 entries.',L);
end

function [labels,mni] = eeglink_bns_atlas(n)
% Backward-compatible atlas helper. Prefer eeglink_load_atlas_visualization.
try
    [labels,mni,~] = eeglink_load_atlas_visualization(n);
catch
    labels = arrayfun(@(k)sprintf('ROI %d',k),1:n,'UniformOutput',false);
    mni = struct('centroids',zeros(n,3));
end
end

function varargout = segment_Visualize_OutputFcn(~,~,handles)
varargout{1} = handles.output;
end
