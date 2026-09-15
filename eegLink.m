function varargout=eegLink(varargin)
%EEGLINK Modern R2026a launcher.
eeglink_setup();
T=eeglink_theme();
fig=figure('Name','EEGLINK R2026a','NumberTitle','off','MenuBar','none','ToolBar','none', ...
    'Color',T.Bg,'Units','pixels','Position',[300 180 760 430],'Resize','off','Visible','off');
movegui(fig,'center');

card=uipanel('Parent',fig,'Units','normalized','Position',[0.06 0.08 0.88 0.84], ...
    'BackgroundColor',T.Card,'BorderType','line','HighlightColor',T.Border);
try
    ax=axes('Parent',card,'Units','normalized','Position',[0.08 0.53 0.30 0.34], ...
        'Visible','off','Color','none');
    rootDir=getappdata(0,'EEGLINK_ROOT');
    logo=fullfile(rootDir,'Icons','logo_new_eegnet.png');
    if isfile(logo)
        [I,~,A]=imread(logo); hi=image(ax,I); if ~isempty(A), set(hi,'AlphaData',A); end
        axis(ax,'image','off');
    end
catch
end
uicontrol('Parent',card,'Style','text','Units','normalized','Position',[0.08 0.37 0.84 0.16], ...
    'String','EEGLINK','HorizontalAlignment','left','FontName',T.FontName,'FontSize',26, ...
    'FontWeight','bold','ForegroundColor',T.Navy,'BackgroundColor',T.Card);
uicontrol('Parent',card,'Style','text','Units','normalized','Position',[0.08 0.27 0.84 0.10], ...
    'String','EEG-to-Brain Networks • MATLAB R2026a','HorizontalAlignment','left', ...
    'FontName',T.FontName,'FontSize',11,'ForegroundColor',T.Muted,'BackgroundColor',T.Card);
uicontrol('Parent',card,'Style','pushbutton','Units','normalized','Position',[0.63 0.10 0.28 0.12], ...
    'String','Open workspace','FontName',T.FontName,'FontSize',11,'FontWeight','bold', ...
    'ForegroundColor',[1 1 1],'BackgroundColor',T.Accent,'Callback',@openMain);

set(fig,'Visible','on');
if nargout, varargout{1}=fig; end

    function openMain(~,~)
        % Keep the launcher alive (hidden) until the workspace has opened
        % successfully.  Do not change DefaultFigureVisible globally: GUIDE
        % and some EEGLINK callbacks create figures during initialization and
        % R2026a can leave the main workspace hidden when that root default is
        % temporarily forced off.
        try, set(fig,'Visible','off'); drawnow; catch, end
        try
            mainFig = eegnet_main;
            if ~isempty(mainFig) && isgraphics(mainFig)
                set(mainFig,'Visible','on','WindowStyle','normal');
                movegui(mainFig,'center');
                figure(mainFig);
                drawnow;
            else
                error('EEGLINK:WorkspaceOpen','The EEGLINK workspace did not return a valid window.');
            end
            try, delete(fig); catch, end
        catch ME
            try, set(fig,'Visible','on'); figure(fig); catch, end
            errordlg(sprintf('Could not open the EEGLINK workspace:\n\n%s',ME.message), ...
                'EEGLINK - Open workspace');
        end
    end
end
