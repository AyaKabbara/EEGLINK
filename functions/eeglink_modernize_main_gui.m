function eeglink_modernize_main_gui(handles,tree)
%EEGLINK_MODERNIZE_MAIN_GUI Plain R2026a main interface.
% Keeps only one EEGLINK logo; removes legacy decorative panel artwork.
if nargin<1 || isempty(handles) || ~isfield(handles,'figure1') || ~isgraphics(handles.figure1), return; end
fig=handles.figure1;
bg=[0.965 0.968 0.972]; card=[1 1 1]; border=[0.84 0.85 0.87]; ink=[0.12 0.14 0.17];
set(fig,'Color',bg,'WindowStyle','normal');

% Functional panels.
for nm={'uipanel4','uipanel19','uipanel6','info_panel','plot_panel'}
    if isfield(handles,nm{1}) && isgraphics(handles.(nm{1}))
        h=handles.(nm{1});
        try, set(h,'BackgroundColor',card,'ForegroundColor',ink,'BorderType','line', ...
            'HighlightColor',border,'ShadowColor',border); catch, end
    end
end

% Remove all decorative legacy art.
for nm={'axes7','axes8','axes9','uipanel26','uipanel27','uipanel29'}
    if isfield(handles,nm{1}) && isgraphics(handles.(nm{1}))
        try, set(handles.(nm{1}),'Visible','off'); catch, end
        try, set(get(handles.(nm{1}),'Children'),'Visible','off'); catch, end
    end
end

% Plain headers.
local_title(handles,'text21','Database',[0.04 0.94 0.50 0.045],ink,card);
local_title(handles,'text22','Information',[0.04 0.88 0.55 0.08],ink,card);
local_title(handles,'text10','Visualization',[0.035 0.945 0.50 0.04],ink,card);

% One logo only, top-right of Visualization.
if isfield(handles,'axes2') && isgraphics(handles.axes2)
    ax=handles.axes2;
    rootDir=getappdata(0,'EEGLINK_ROOT');
    if isempty(rootDir), rootDir=fileparts(fileparts(mfilename('fullpath'))); end
    logo=fullfile(rootDir,'Icons','logo_new_eegnet.png');
    try
        cla(ax);
        set(ax,'Units','normalized','Position',[0.845 0.915 0.13 0.075], ...
            'Visible','off','Color','none','XTick',[],'YTick',[],'Box','off');
        if isfile(logo)
            [I,~,A]=imread(logo);
            hi=image(ax,I);
            if ~isempty(A), set(hi,'AlphaData',A); end
            axis(ax,'image','off');
        end
        uistack(ax,'top');
    catch
        try, set(ax,'Visible','off'); catch, end
    end
end

% Content regions.
if isfield(handles,'info_panel') && isgraphics(handles.info_panel)
    set(handles.info_panel,'Units','normalized','Position',[0.035 0.05 0.93 0.78], ...
        'Visible','on','BorderType','none','BackgroundColor',card);
end
if isfield(handles,'plot_panel') && isgraphics(handles.plot_panel)
    set(handles.plot_panel,'Units','normalized','Position',[0.025 0.035 0.95 0.885], ...
        'BackgroundColor',card,'BorderType','none');
end
if nargin>=2 && ~isempty(tree)
    try, eeglink_fit_tree_to_panel(tree,handles.uipanel4); catch, end
end
end

function local_title(handles,name,label,pos,ink,bg)
if ~isfield(handles,name) || ~isgraphics(handles.(name)), return; end
set(handles.(name),'String',label,'Units','normalized','Position',pos, ...
    'HorizontalAlignment','left','FontUnits','points','FontSize',12, ...
    'FontWeight','bold','ForegroundColor',ink,'BackgroundColor',bg);
end
