function eeglink_layout_microstate_form(fig)
%EEGLINK_LAYOUT_MICROSTATE_FORM Modern layout for dynamic microstate settings.
if nargin<1 || ~isgraphics(fig), return; end
h=guidata(fig); if isempty(h), return; end
T=eeglink_theme();
set(fig,'Units','pixels','Position',[240 70 820 750],'Resize','off','Color',T.Bg, ...
    'Name','Brain Network States','NumberTitle','off','WindowStyle','normal');
movegui(fig,'center');
try, set(h.axes1,'Visible','off'); delete(get(h.axes1,'Children')); catch, end
try, set(h.uipanel1,'Units','pixels','Position',[0 0 820 750],'BorderType','none','BackgroundColor',T.Bg); end
try, set(h.uipanel2,'Units','pixels','Position',[36 190 748 492],'BorderType','line','Title','Network-state segmentation', ...
        'BackgroundColor',T.Card,'ForegroundColor',T.Text,'HighlightColor',T.Border, ...
        'FontName',T.FontName,'FontUnits','points','FontSize',11,'FontWeight','bold'); end
uicontrol(fig,'Style','text','Units','pixels','Position',[38 704 700 30], ...
    'String','Brain Network States','HorizontalAlignment','left','FontName',T.FontName, ...
    'FontUnits','points','FontSize',16,'FontWeight','bold','ForegroundColor',T.Navy,'BackgroundColor',T.Bg);
uicontrol(fig,'Style','text','Units','pixels','Position',[38 678 700 22], ...
    'String','Cluster time-resolved connectivity into recurrent network states', ...
    'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',9.5, ...
    'ForegroundColor',T.Muted,'BackgroundColor',T.Bg);
try, set(h.pop_dataForm,'Units','pixels','Position',[28 386 260 32],'FontSize',10.5); end
try, set(h.panel_settings,'Units','pixels','Position',[28 218 690 150],'Title','Settings','BackgroundColor',T.Card); end
try, set(h.text13,'Units','pixels','Position',[28 91 185 26],'String','Segmentation algorithm','FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.pop_algo,'Units','pixels','Position',[220 88 420 32],'FontSize',10.5); end
try, set(h.text14,'Units','pixels','Position',[28 50 185 26],'String','Sorting method','FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.pop_sorting,'Units','pixels','Position',[220 47 420 32],'FontSize',10.5); end
try, set(h.text10,'Units','pixels','Position',[28 10 185 26],'String','Number of network states','FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.edit_Nmicrostates,'Units','pixels','Position',[220 8 110 30],'FontSize',10.5); end

try, set(h.panel_kmeans,'Units','pixels','Position',[28 78 690 125],'Title','Advanced settings','BackgroundColor',T.Card); end
try, set(h.text8,'Units','pixels','Position',[22 63 175 26],'String','Number of repetitions','FontSize',10,'BackgroundColor',T.Card); end
try, set(h.edit_Nrep,'Units','pixels','Position',[198 61 90 30],'FontSize',10.5); end
try, set(h.text5,'Units','pixels','Position',[340 63 155 26],'String','Maximum iterations','FontSize',10,'BackgroundColor',T.Card); end
try, set(h.edit_maxIter,'Units','pixels','Position',[505 61 110 30],'FontSize',10.5); end
try, set(h.text15,'Units','pixels','Position',[22 23 175 26],'String','Convergence threshold','FontSize',10,'BackgroundColor',T.Card); end
try, set(h.edit_convThresh,'Units','pixels','Position',[198 21 120 30],'FontSize',10.5); end
try, set(h.panel_taahc,'Units','pixels','Position',[28 78 690 125],'Title','TAAHC settings','BackgroundColor',T.Card); end
try, set(h.check_polarity,'Units','pixels','Position',[24 58 150 28],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.check_det,'Units','pixels','Position',[24 24 150 28],'FontSize',10.5,'BackgroundColor',T.Card); end
try, set(h.push_run,'Parent',fig,'Units','pixels','Position',[626 20 158 42],'String','Run analysis','FontSize',10.5,'FontWeight','bold', ...
        'ForegroundColor',[1 1 1],'BackgroundColor',T.Accent); end
try, set(h.uipanel7,'Units','pixels','Position',[36 80 748 96],'Title','Results','BackgroundColor',T.Card); end
btns={'push_deltaRes','push_thetaRes','push_alphaRes','push_betaRes','push_gammaRes','push_customRes'};
xs=[18 136 254 372 490 608];
for k=1:numel(btns)
    try, set(h.(btns{k}),'Units','pixels','Position',[xs(k) 26 104 36],'FontSize',9.8); catch, end
end
try, set(h.push_save,'Parent',fig,'Units','pixels','Position',[492 20 118 42],'String','Save results','FontSize',9.5); end
end
