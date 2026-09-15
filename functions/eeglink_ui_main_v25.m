function eeglink_ui_main_v25(handles,tree)
%EEGLINK_UI_MAIN_V25 Modern EEGLINK desktop shell while preserving the data tree.
if nargin<1 || isempty(handles) || ~isfield(handles,'figure1') || ~isgraphics(handles.figure1), return; end
if nargin<2, tree=[]; end
T=eeglink_theme(); fig=handles.figure1;

% Remove previous Pass25 chrome if the figure is relaid out.
try, delete(findall(fig,'Tag','EEGLINK25_CHROME')); catch, end

try
    set(fig,'Units','pixels','Position',[80 70 1420 830], ...
        'Color',T.Bg,'MenuBar','none','ToolBar','none','Resize','on', ...
        'Name','EEGLINK R2026a','NumberTitle','off');
    movegui(fig,'center');
catch
end

% Hide obsolete GUIDE artwork/text; functional panels remain.
for nm={'axes7','axes8','axes9','uipanel26','uipanel27','uipanel29','text21','text22','text10'}
    if isfield(handles,nm{1}) && isgraphics(handles.(nm{1}))
        try, set(handles.(nm{1}),'Visible','off'); catch, end
    end
end

% Navigation rail.
rail=uipanel('Parent',fig,'Units','normalized','Position',[0 0 0.066 1], ...
    'BackgroundColor',T.Navy,'BorderType','none','Tag','EEGLINK25_CHROME');

% Header.
header=uipanel('Parent',fig,'Units','normalized','Position',[0.066 0.916 0.934 0.084], ...
    'BackgroundColor',T.Card,'BorderType','none','Tag','EEGLINK25_CHROME');

% Large brand title drawn with axes/text rather than a text uicontrol.
% This avoids Windows/MATLAB clipping the top/left of large bold glyphs.
brandAx=axes('Parent',header,'Units','normalized','Position',[0.018 0.10 0.62 0.82], ...
    'Visible','off','Color','none','XLim',[0 1],'YLim',[0 1],'Tag','EEGLINK25_CHROME');
text(brandAx,0.00,0.72,'EEGLINK','Units','normalized','Interpreter','none', ...
    'FontName',T.FontName,'FontSize',27,'FontWeight','bold','Color',T.Navy, ...
    'VerticalAlignment','middle','HorizontalAlignment','left','Clipping','off');
text(brandAx,0.305,0.73,'R2026a','Units','normalized','Interpreter','none', ...
    'FontName',T.FontName,'FontSize',13,'FontWeight','bold','Color',T.Accent, ...
    'VerticalAlignment','middle','HorizontalAlignment','left','Clipping','off');
text(brandAx,0.00,0.23,'EEG-to-Brain Networks  •  subjects, sources, connectivity & dynamics', ...
    'Units','normalized','Interpreter','none','FontName',T.FontName,'FontSize',T.FontSmall, ...
    'Color',T.Muted,'VerticalAlignment','middle','HorizontalAlignment','left','Clipping','off');

% One logo only.
try
    ax=axes('Parent',header,'Units','normalized','Position',[0.835 0.12 0.145 0.78], ...
        'Visible','off','Color','none','Tag','EEGLINK25_CHROME');
    rootDir=getappdata(0,'EEGLINK_ROOT');
    logo=fullfile(rootDir,'Icons','logo_new_eegnet.png');
    if isfile(logo)
        [I,~,A]=imread(logo); him=image(ax,I); if ~isempty(A), set(him,'AlphaData',A); end
        axis(ax,'image','off');
    end
catch
end

% Bottom status bar.
status=uipanel('Parent',fig,'Units','normalized','Position',[0.066 0 0.934 0.045], ...
    'BackgroundColor',T.Card,'BorderType','none','Tag','EEGLINK25_CHROME');
uicontrol('Parent',status,'Style','text','Units','normalized','Position',[0.018 0.12 0.55 0.70], ...
    'String','Ready  •  Right-click any tree item for subject/epoch-specific actions', ...
    'HorizontalAlignment','left','FontName',T.FontName,'FontSize',T.FontSmall, ...
    'ForegroundColor',T.Muted,'BackgroundColor',T.Card,'Tag','EEGLINK25_CHROME');

% Main cards: Database + Information + Visualization.
try
    set(handles.uipanel4,'Units','normalized','Position',[0.082 0.455 0.245 0.435], ...
        'BackgroundColor',T.Card,'ForegroundColor',T.Text,'BorderType','line', ...
        'HighlightColor',T.Border,'ShadowColor',T.Border,'Title','Database', ...
        'FontName',T.FontName,'FontUnits','points','FontSize',T.FontSection,'FontWeight','bold');
catch
end
try
    set(handles.uipanel19,'Units','normalized','Position',[0.082 0.070 0.245 0.355], ...
        'BackgroundColor',T.Card,'ForegroundColor',T.Text,'BorderType','line', ...
        'HighlightColor',T.Border,'ShadowColor',T.Border,'Title','Information', ...
        'FontName',T.FontName,'FontUnits','points','FontSize',T.FontSection,'FontWeight','bold');
catch
end
try
    set(handles.uipanel6,'Units','normalized','Position',[0.342 0.070 0.643 0.820], ...
        'BackgroundColor',T.Card,'ForegroundColor',T.Text,'BorderType','line', ...
        'HighlightColor',T.Border,'ShadowColor',T.Border,'Title','Visualization', ...
        'FontName',T.FontName,'FontUnits','points','FontSize',T.FontSection,'FontWeight','bold');
catch
end
try
    set(handles.info_panel,'Units','normalized','Position',[0.035 0.035 0.93 0.91], ...
        'BackgroundColor',T.Card,'BorderType','none');
catch
end
try
    set(handles.plot_panel,'Units','normalized','Position',[0.025 0.035 0.95 0.92], ...
        'BackgroundColor',T.Card,'BorderType','none');
catch
end
if ~isempty(tree)
    try
        eeglink_fit_tree_to_panel(tree,handles.uipanel4);
        tree.UI.FontName=T.FontName; tree.UI.FontSize=10;
    catch
    end
end

% Navigation actions. The rail mirrors the scientific workflow; the Database tree
% remains the explicit data selector and batch operations remain available.
makeNavButton(rail,0.855,'Home','Workspace',@(s,e)showHome());
makeNavButton(rail,0.755,'Load EEG','New subject + import EEG',@(s,e)eeglink_load_eeg_v25());
makeNavButton(rail,0.655,'Preprocess','Choose signal/epoch or batch subjects',@(s,e)eeglink_workflow_v25('preprocessing'));
makeNavButton(rail,0.555,'Sources','Source reconstruction: selected or batch',@(s,e)eeglink_workflow_v25('source'));
makeNavButton(rail,0.455,'Connectivity','Connectivity: selected or batch',@(s,e)eeglink_workflow_v25('connectivity'));
makeNavButton(rail,0.355,'Network','Visualize / quantify from tree',@(s,e)networkHint());
makeNavButton(rail,0.255,'Network States','Brain Network States from dynamic connectivity',@(s,e)dispatch('dyn_SL_mb_Callback',s,e));
makeNavButton(rail,0.155,'Group','Group analysis / NBS / BCT',@(s,e)dispatch('GA_mb_Callback',s,e));
makeNavButton(rail,0.055,'Save','Save EEGLINK dataset',@(s,e)dispatch('save_mb_Callback',s,e));

    function showHome()
        try, set(handles.plot_panel,'Visible','off'); set(handles.info_panel,'Visible','off'); catch, end
    end

    function networkHint()
        msgbox({'Select a Connectivity frequency-band node in the Database tree.', ...
            'Right-click it and choose Visualize network or Quantify graph.'}, ...
            'EEGLINK - Network visualization','help');
    end

    function dispatch(cb,s,e)
        try
            eegnet_main(cb,s,e,guidata(fig));
        catch ME
            errordlg(ME.message,'EEGLINK');
        end
    end

    function makeNavButton(parent,y,label,tip,cb)
        key=lower(strrep(label,'-',''));
        switch key
            case 'home', ik='new';
            case {'load','load eeg'}, ik='load';
            case {'preprocess','preprocessing'}, ik='multi';
            case {'sources','source'}, ik='bids';
            case 'connectivity', ik='group';
            case {'network','visualize'}, ik='dyn';
            case {'network states','microstates','microstate'}, ik='gdyn';
            case {'group','groups'}, ik='group';
            case 'save', ik='save';
            otherwise, ik='new';
        end
        uicontrol('Parent',parent,'Style','pushbutton','Units','normalized', ...
            'Position',[0.25 y+0.025 0.50 0.052],'String','','CData',eeglink_nav_icon(ik,T), ...
            'TooltipString',tip,'BackgroundColor',T.Navy,'Callback',cb,'Tag','EEGLINK25_CHROME');
        uicontrol('Parent',parent,'Style','text','Units','normalized', ...
            'Position',[0.04 y-0.003 0.92 0.028],'String',label,'HorizontalAlignment','center', ...
            'FontName',T.FontName,'FontUnits','points','FontSize',8.5,'FontWeight','bold', ...
            'ForegroundColor',[0.92 0.96 1.00],'BackgroundColor',T.Navy,'Tag','EEGLINK25_CHROME');
    end
end
