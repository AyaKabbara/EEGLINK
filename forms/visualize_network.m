function varargout=visualize_network(mat)
%VISUALIZE_NETWORK Fast programmatic EEGLINK network viewer (R2026a).
% Replaces the legacy GUIDE form to avoid delayed restyling/superposed controls.

if nargin<1 || isempty(mat), error('EEGLINK:VisualizeNetwork','Connectivity matrix is required.'); end
nROI=size(mat,2);
[scout_labels,scout_mni,Surfmatrix]=eeglink_load_atlas_visualization(nROI);

fig=figure('Name','Visualize network','NumberTitle','off','MenuBar','none', ...
    'ToolBar','none','Color',[0.97 0.97 0.98],'Units','pixels', ...
    'Position',[150 100 1050 680],'Resize','on','Visible','off');

left=uipanel('Parent',fig,'Title','Network parameters','FontSize',11, ...
    'Units','normalized','Position',[0.02 0.08 0.29 0.84], ...
    'BackgroundColor',[1 1 1]);

uicontrol('Parent',left,'Style','text','String','Threshold type:', ...
    'Units','normalized','Position',[0.06 0.84 0.38 0.07], ...
    'HorizontalAlignment','left','BackgroundColor',[1 1 1],'FontSize',10);
pop=uicontrol('Parent',left,'Style','popupmenu', ...
    'String',{'Absolute (% of max)','Density (keep strongest %)'}, ...
    'Units','normalized','Position',[0.47 0.845 0.47 0.07], ...
    'FontSize',10,'BackgroundColor','white','Callback',@refresh);

uicontrol('Parent',left,'Style','text','String','Threshold:', ...
    'Units','normalized','Position',[0.06 0.72 0.38 0.07], ...
    'HorizontalAlignment','left','BackgroundColor',[1 1 1],'FontSize',10);
editThr=uicontrol('Parent',left,'Style','edit','String','0.90', ...
    'Units','normalized','Position',[0.47 0.735 0.47 0.065], ...
    'FontSize',10,'BackgroundColor','white');

labels=uicontrol('Parent',left,'Style','checkbox','String','Show ROI labels', ...
    'Units','normalized','Position',[0.06 0.61 0.70 0.07], ...
    'Value',0,'BackgroundColor',[1 1 1],'FontSize',10,'Callback',@refresh);

btn=uicontrol('Parent',left,'Style','pushbutton','String','Apply', ...
    'Units','normalized','Position',[0.28 0.50 0.46 0.075], ...
    'FontSize',10.5,'Callback',@refresh);

txtWindow=uicontrol('Parent',left,'Style','text','String','', ...
    'Units','normalized','Position',[0.06 0.34 0.88 0.07], ...
    'HorizontalAlignment','left','BackgroundColor',[1 1 1],'FontSize',10);

slider=[];
if ndims(mat)==3
    nWin=size(mat,1);
    uicontrol('Parent',left,'Style','text','String','Dynamic window:', ...
        'Units','normalized','Position',[0.06 0.26 0.88 0.06], ...
        'HorizontalAlignment','left','BackgroundColor',[1 1 1],'FontSize',10);
    slider=uicontrol('Parent',left,'Style','slider','Min',1,'Max',nWin,'Value',1, ...
        'SliderStep',[1/max(nWin-1,1) min(10/max(nWin-1,1),1)], ...
        'Units','normalized','Position',[0.06 0.20 0.88 0.055], ...
        'Callback',@sliderChanged);
    txtWindow.String=sprintf('Window 1 / %d',nWin);
end

ax=axes('Parent',fig,'Units','normalized','Position',[0.35 0.08 0.62 0.84], ...
    'Color','white');

movegui(fig,'center');
refresh();
set(fig,'Visible','on');

if nargout, varargout{1}=fig; end

    function sliderChanged(~,~)
        if ~isempty(slider)
            slider.Value=round(slider.Value);
            txtWindow.String=sprintf('Window %d / %d',round(slider.Value),size(mat,1));
        end
        refresh();
    end

    function refresh(~,~)
        val=str2double(editThr.String);
        if ~isfinite(val) || val<0 || val>1
            val=0.90; editThr.String='0.90';
        end
        if pop.Value==1, meth='thresh_abs'; else, meth='thresh_conn'; end
        if ndims(mat)==2, C=mat; else, C=squeeze(mat(round(slider.Value),:,:)); end
        axes(ax);
        go_view_brainnetviewer_eeg(C,meth,val,labels.Value,scout_labels,scout_mni,Surfmatrix);
    end
end
