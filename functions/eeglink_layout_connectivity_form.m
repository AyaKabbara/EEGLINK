function eeglink_layout_connectivity_form(fig)
%EEGLINK_LAYOUT_CONNECTIVITY_FORM Modern compact layout for connectivity settings.
if nargin<1 || ~isgraphics(fig), return; end
h=guidata(fig); if isempty(h), return; end
T=eeglink_theme();
set(fig,'Units','pixels','Position',[260 170 720 500],'Resize','off', ...
    'Color',T.Bg,'Name','Compute connectivity','NumberTitle','off','WindowStyle','normal');
movegui(fig,'center');
try, set(h.axes1,'Visible','off'); delete(get(h.axes1,'Children')); catch, end
try, set(h.axes1,'Position',[1 1 1 1]); catch, end

% Header texts are created programmatically so nothing is clipped.
uicontrol(fig,'Style','text','Units','pixels','Position',[36 448 630 30], ...
    'String','Connectivity','HorizontalAlignment','left','FontName',T.FontName, ...
    'FontUnits','points','FontSize',16,'FontWeight','bold','ForegroundColor',T.Navy,'BackgroundColor',T.Bg);
uicontrol(fig,'Style','text','Units','pixels','Position',[36 422 630 22], ...
    'String','Choose connectivity measure, approach, and frequency bands', ...
    'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',9.5, ...
    'ForegroundColor',T.Muted,'BackgroundColor',T.Bg);

% Measure row
try, set(h.text8,'Units','pixels','Position',[45 374 190 25],'String','Connectivity measure', ...
        'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',10.5, ...
        'FontWeight','bold','BackgroundColor',T.Bg); end
try, set(h.popupmenu1,'Units','pixels','Position',[245 370 200 32],'FontName',T.FontName,'FontSize',10.5); end

% Approach card
pA=findobj(fig,'Tag','uipanel3');
if ~isempty(pA)
    set(pA,'Units','pixels','Position',[36 205 280 145],'Title','Approach', ...
        'FontName',T.FontName,'FontUnits','points','FontSize',11,'FontWeight','bold', ...
        'BackgroundColor',T.Card,'ForegroundColor',T.Text,'BorderType','line','HighlightColor',T.Border);
end
try, set(h.st_check,'Units','pixels','Position',[22 82 115 27],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.dyn_check,'Units','pixels','Position',[22 47 115 27],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.text14,'Units','pixels','Position',[145 48 75 25],'String','Overlap %','FontSize',9.5,'BackgroundColor',T.Card); end
try, set(h.overlap_edit,'Units','pixels','Position',[220 46 45 29],'FontSize',10.5); end

% Frequency card
pF=findobj(fig,'Tag','uipanel4');
if ~isempty(pF)
    set(pF,'Units','pixels','Position',[334 205 350 145],'Title','Frequency band', ...
        'FontName',T.FontName,'FontUnits','points','FontSize',11,'FontWeight','bold', ...
        'BackgroundColor',T.Card,'ForegroundColor',T.Text,'BorderType','line','HighlightColor',T.Border);
end
try, set(h.delta_check,'Units','pixels','Position',[20 82 92 27],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.alpha_check,'Units','pixels','Position',[118 82 92 27],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.gamma_check,'Units','pixels','Position',[216 82 105 27],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.theta_check,'Units','pixels','Position',[20 48 92 27],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.beta_check,'Units','pixels','Position',[118 48 92 27],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.bb_check,'Units','pixels','Position',[216 48 115 27],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.custom_check,'Units','pixels','Position',[20 13 95 27],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.minfreq_edit,'Units','pixels','Position',[118 11 55 29],'FontSize',10.5); end
try, set(h.text13,'Units','pixels','Position',[178 14 25 22],'String','to','FontSize',9.5,'BackgroundColor',T.Card); end
try, set(h.maxfreq_edit,'Units','pixels','Position',[207 11 55 29],'FontSize',10.5); end

runBtn=findobj(fig,'Tag','push_go');
if ~isempty(runBtn)
    set(runBtn,'Units','pixels','Position',[548 118 136 42],'String','Run connectivity', ...
        'FontName',T.FontName,'FontUnits','points','FontSize',10.5,'FontWeight','bold', ...
        'ForegroundColor',[1 1 1],'BackgroundColor',T.Accent);
end
uicontrol(fig,'Style','text','Units','pixels','Position',[38 105 470 54], ...
    'String','Static and dynamic connectivity can be computed together. Dynamic analysis uses the overlap setting above.', ...
    'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',9.5, ...
    'ForegroundColor',T.Muted,'BackgroundColor',T.Bg);
end
