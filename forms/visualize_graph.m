function varargout=visualize_graph(mat)
%VISUALIZE_GRAPH Node-only graph-metric viewer.
% Graph metrics are displayed as ROI nodes only; connectivity edges are not shown.

if nargin<1 || isempty(mat), error('EEGLINK:VisualizeGraph','Connectivity matrix is required.'); end
nROI=size(mat,2);
[scout_labels,scout_mni,Surfmatrix]=eeglink_load_atlas_visualization(nROI);

fig=figure('Name','Quantify graph','NumberTitle','off','MenuBar','none', ...
    'ToolBar','none','Color',[0.97 0.97 0.98],'Units','pixels', ...
    'Position',[150 100 1080 700],'Resize','on','Visible','off');

left=uipanel('Parent',fig,'Title','Graph metric','FontSize',11, ...
    'Units','normalized','Position',[0.02 0.07 0.30 0.86], ...
    'BackgroundColor',[1 1 1]);

uicontrol('Parent',left,'Style','text','String','Metric:', ...
    'Units','normalized','Position',[0.06 0.86 0.32 0.06], ...
    'HorizontalAlignment','left','BackgroundColor',[1 1 1],'FontSize',10);
metricPop=uicontrol('Parent',left,'Style','popupmenu', ...
    'String',{'Strength','Degree','Clustering coefficient','Betweenness centrality', ...
              'Connector hub (BCT)','Provincial hub (BCT)'}, ...
    'Units','normalized','Position',[0.40 0.865 0.54 0.065], ...
    'FontSize',10,'BackgroundColor','white','Callback',@refresh);

uicontrol('Parent',left,'Style','text','String','Node selection:', ...
    'Units','normalized','Position',[0.06 0.74 0.34 0.06], ...
    'HorizontalAlignment','left','BackgroundColor',[1 1 1],'FontSize',10);
modePop=uicontrol('Parent',left,'Style','popupmenu', ...
    'String',{'Relative to maximum','Top percentage of ROIs'}, ...
    'Units','normalized','Position',[0.40 0.745 0.54 0.065], ...
    'FontSize',10,'BackgroundColor','white','Callback',@updateThresholdLabel);

thrLabel=uicontrol('Parent',left,'Style','text','String','Threshold (0-1):', ...
    'Units','normalized','Position',[0.06 0.63 0.34 0.06], ...
    'HorizontalAlignment','left','BackgroundColor',[1 1 1],'FontSize',10);
editThr=uicontrol('Parent',left,'Style','edit','String','0.90', ...
    'Units','normalized','Position',[0.40 0.64 0.54 0.06], ...
    'FontSize',10,'BackgroundColor','white');

labels=uicontrol('Parent',left,'Style','checkbox','String','Show ROI labels', ...
    'Units','normalized','Position',[0.06 0.52 0.70 0.06], ...
    'Value',0,'BackgroundColor',[1 1 1],'FontSize',10,'Callback',@refresh);

uicontrol('Parent',left,'Style','pushbutton','String','Apply', ...
    'Units','normalized','Position',[0.29 0.42 0.43 0.07], ...
    'FontSize',10.5,'Callback',@refresh);

status=uicontrol('Parent',left,'Style','text', ...
    'String','Node size and color represent the selected graph metric. No edges are displayed.', ...
    'Units','normalized','Position',[0.06 0.27 0.88 0.11], ...
    'HorizontalAlignment','left','BackgroundColor',[1 1 1], ...
    'ForegroundColor',[0.30 0.30 0.34],'FontSize',9);

txtWindow=uicontrol('Parent',left,'Style','text','String','', ...
    'Units','normalized','Position',[0.06 0.16 0.88 0.06], ...
    'HorizontalAlignment','left','BackgroundColor',[1 1 1],'FontSize',10);
slider=[];
if ndims(mat)==3
    nWin=size(mat,1);
    slider=uicontrol('Parent',left,'Style','slider','Min',1,'Max',nWin,'Value',1, ...
        'SliderStep',[1/max(nWin-1,1) min(10/max(nWin-1,1),1)], ...
        'Units','normalized','Position',[0.06 0.10 0.88 0.05], ...
        'Callback',@sliderChanged);
    txtWindow.String=sprintf('Window 1 / %d',nWin);
end

ax=axes('Parent',fig,'Units','normalized','Position',[0.36 0.07 0.61 0.86], ...
    'Color','white');

movegui(fig,'center');
refresh();
set(fig,'Visible','on');
if nargout, varargout{1}=fig; end

    function sliderChanged(~,~)
        slider.Value=round(slider.Value);
        txtWindow.String=sprintf('Window %d / %d',round(slider.Value),size(mat,1));
        refresh();
    end

    function updateThresholdLabel(~,~)
        if modePop.Value==1
            thrLabel.String='Threshold (0-1):';
            editThr.String='0.90';
        else
            thrLabel.String='Top fraction (0-1):';
            editThr.String='0.10';
        end
        refresh();
    end

    function refresh(~,~)
        val=str2double(editThr.String);
        if ~isfinite(val) || val<0 || val>1
            if modePop.Value==1, val=0.90; editThr.String='0.90';
            else, val=0.10; editThr.String='0.10'; end
        end

        params={'Str','Deg','CC','BC','Con','Prov'};
        param=params{metricPop.Value};

        if ndims(mat)==2, C=mat; else, C=squeeze(mat(round(slider.Value),:,:)); end

        % Compute graph metric on the full finite weighted matrix.
        C=double(C); C(~isfinite(C))=0; C=(C+C')/2;
        C(1:size(C,1)+1:end)=0;

        try
            metric=eeglink_graph_metric(C,param);
            if modePop.Value==1, mode='relative'; else, mode='toppercent'; end
            eeglink_render_metric_nodes(ax,metric,scout_labels,scout_mni,Surfmatrix,labels.Value,mode,val);
            status.ForegroundColor=[0.30 0.30 0.34];
            status.String=sprintf('%s computed successfully. Node size and color encode the metric.', ...
                metricPop.String{metricPop.Value});
        catch ME
            status.ForegroundColor=[0.70 0.10 0.10];
            status.String=ME.message;
            if strcmp(ME.identifier,'EEGLINK:BCTMissing')
                errordlg(ME.message,'EEGLINK - BCT required');
            end
        end
    end
end
