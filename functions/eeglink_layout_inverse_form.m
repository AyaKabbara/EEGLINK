function eeglink_layout_inverse_form(fig)
%EEGLINK_LAYOUT_INVERSE_FORM Compact R2026a source-reconstruction dialog.
if nargin<1 || ~isgraphics(fig), return; end
h=guidata(fig); if isempty(h), return; end

set(fig,'Units','pixels','Position',[180 80 760 650],'Resize','off', ...
    'Color',[.965 .970 .978],'Name','Compute sources','NumberTitle','off');
movegui(fig,'center');
try, set(h.axes1,'Visible','off'); end
try, kids=get(h.axes1,'Children'); set(kids,'Visible','off'); catch, end

ctrls=findall(fig,'Type','uicontrol');
for k=1:numel(ctrls)
    try, set(ctrls(k),'FontUnits','points','FontSize',10,'FontWeight','normal'); catch, end
end

% Head model card
try, set(h.uipanel2,'Units','pixels','Position',[35 390 690 205], ...
        'Title','Head model parameters','FontUnits','points','FontSize',11); end
try, set(h.text9,'Units','pixels','Position',[45 135 220 28], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.scalp_cond,'Units','pixels','Position',[300 132 330 34],'FontSize',10.5); end
try, set(h.text12,'Units','pixels','Position',[45 83 220 28], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.skull_cond,'Units','pixels','Position',[300 80 330 34],'FontSize',10.5); end
try, set(h.text13,'Units','pixels','Position',[45 31 220 28], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.brain_cond,'Units','pixels','Position',[300 28 330 34],'FontSize',10.5); end

% Inverse card
try, set(h.uipanel3,'Units','pixels','Position',[35 185 690 190], ...
        'Title','Inverse solution parameters','FontUnits','points','FontSize',11); end
try, set(h.text14,'Units','pixels','Position',[45 120 190 28], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.pop_inversemethod,'Units','pixels','Position',[270 118 365 32],'FontSize',10.5); end
try, set(h.text22,'Units','pixels','Position',[45 72 190 28], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.pop_atlas,'Units','pixels','Position',[270 70 365 32],'FontSize',10.5); end
try, set(h.text23,'Units','pixels','Position',[45 24 190 28], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.pop_scoutfunction,'Units','pixels','Position',[270 22 365 32],'FontSize',10.5); end

% Anatomy row
try, set(h.uibuttongroup3,'Units','pixels','Position',[35 105 690 65], ...
        'BorderType','none'); end
try, set(h.rd_default,'Units','pixels','Position',[25 18 220 28],'FontSize',10.5); end
try
    set(h.rd_fs,'Units','pixels','Position',[285 18 350 28],'FontSize',10.5, ...
        'String','Individual FreeSurfer anatomy (not available yet)','Enable','off');
end

try, set(h.push_go,'Units','pixels','Position',[300 35 160 45],'FontSize',10.5); end
try, set(h.text25,'Visible','off'); end
end
