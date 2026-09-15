function eeglink_layout_visualize_network(fig)
if nargin<1 || ~isgraphics(fig), return; end
h=guidata(fig); if isempty(h), return; end
set(fig,'Units','pixels','Position',[170 80 980 650],'Resize','on','Color',[.965 .970 .978], ...
    'Name','Visualize network','NumberTitle','off'); movegui(fig,'center');
try, set(h.axes1,'Visible','off'); kids=get(h.axes1,'Children'); set(kids,'Visible','off'); catch, end
try, set(h.axes2,'Units','pixels','Position',[385 75 560 530]); end
try, set(h.uibuttongroup1,'Units','pixels','Position',[30 90 320 250]); end

try, set(h.threshtype_pop,'Units','pixels','Position',[145 420 180 30],'FontSize',10); end
try, set(h.thresh_edit,'Units','pixels','Position',[145 375 180 30],'FontSize',10); end

try, set(h.labels_check,'Units','pixels','Position',[45 330 250 28],'FontSize',10); end
ctrls=findall(fig,'Type','uicontrol');
for k=1:numel(ctrls), try, set(ctrls(k),'FontUnits','points','FontSize',10); catch, end, end
end
