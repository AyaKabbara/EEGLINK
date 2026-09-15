function eeglink_layout_group_selector(fig)
%EEGLINK_LAYOUT_GROUP_SELECTOR Modern layout for two-group selection.
if nargin<1 || ~isgraphics(fig), return; end
h=guidata(fig); if isempty(h), return; end
T=eeglink_theme();
set(fig,'Units','pixels','Position',[260 180 820 470],'Resize','off','Color',T.Bg, ...
    'Name','Group analysis','NumberTitle','off','WindowStyle','normal');
movegui(fig,'center');
try, set(h.axes2,'Visible','off'); delete(get(h.axes2,'Children')); catch, end

try, set(h.text15,'Units','pixels','Position',[38 420 650 30], ...
        'String','Select subjects for the two groups','HorizontalAlignment','left', ...
        'FontName',T.FontName,'FontUnits','points','FontSize',16,'FontWeight','bold', ...
        'ForegroundColor',T.Navy,'BackgroundColor',T.Bg); end
p=findobj(fig,'Tag','uipanel3');
if ~isempty(p)
    set(p,'Units','pixels','Position',[36 52 748 350],'Title','Subjects', ...
        'FontName',T.FontName,'FontUnits','points','FontSize',11,'FontWeight','bold', ...
        'BackgroundColor',T.Card,'ForegroundColor',T.Text,'BorderType','line','HighlightColor',T.Border);
end
% column labels
try, set(h.text12,'Units','pixels','Position',[25 292 190 26],'String','Group 1','FontSize',11,'FontWeight','bold','BackgroundColor',T.Card); end
try, set(h.text14,'Units','pixels','Position',[280 292 190 26],'String','All subjects','FontSize',11,'FontWeight','bold','BackgroundColor',T.Card); end
try, set(h.text13,'Units','pixels','Position',[535 292 190 26],'String','Group 2','FontSize',11,'FontWeight','bold','BackgroundColor',T.Card); end
try, set(h.list_G1,'Units','pixels','Position',[22 72 190 218],'FontSize',10.5); end
try, set(h.list_all,'Units','pixels','Position',[279 72 190 218],'FontSize',10.5); end
try, set(h.list_G2,'Units','pixels','Position',[536 72 190 218],'FontSize',10.5); end
% transfer controls
try, set(h.push_add_G1,'Units','pixels','Position',[220 198 48 34],'String','←','FontSize',12); end
try, set(h.push_remove_G1,'Units','pixels','Position',[220 154 48 34],'String','→','FontSize',12); end
try, set(h.push_addG2,'Units','pixels','Position',[478 198 48 34],'String','→','FontSize',12); end
try, set(h.push_removeG2,'Units','pixels','Position',[478 154 48 34],'String','←','FontSize',12); end
try, set(h.push_extG1,'Units','pixels','Position',[80 24 76 34],'String','Add files','FontSize',9.5); end
try, set(h.push_extG2,'Units','pixels','Position',[596 24 76 34],'String','Add files','FontSize',9.5); end
try, set(h.push_run,'Units','pixels','Position',[306 20 138 40],'String','Continue','FontSize',10.5,'FontWeight','bold', ...
        'ForegroundColor',[1 1 1],'BackgroundColor',T.Accent); end
end
