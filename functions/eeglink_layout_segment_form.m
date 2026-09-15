function eeglink_layout_segment_form(fig)
%EEGLINK_LAYOUT_SEGMENT_FORM Compact R2026a layout for Rest/Task segmentation.
if nargin<1 || ~isgraphics(fig), return; end
h=guidata(fig); if isempty(h), return; end

set(fig,'Units','pixels','Position',[200 120 720 560],'Resize','off', ...
    'Color',[.965 .970 .978],'Name','Divide EEG into epochs','NumberTitle','off');
movegui(fig,'center');

% Hide obsolete logo/artwork; use the space for controls.
try, set(h.axes1,'Visible','off'); end
try
    kids=get(h.axes1,'Children'); set(kids,'Visible','off');
catch
end

% Common font setup.
ctrls=findall(fig,'Type','uicontrol');
for k=1:numel(ctrls)
    try
        set(ctrls(k),'FontUnits','points','FontSize',10,'FontWeight','normal');
    catch
    end
end
panels=findall(fig,'Type','uipanel');
for k=1:numel(panels)
    try, set(panels(k),'FontUnits','points','FontSize',10.5); catch, end
end

% Header.
try, set(h.text13,'Units','pixels','Position',[42 488 120 28], ...
        'FontSize',11,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.popupmenu2,'Units','pixels','Position',[165 486 500 32],'FontSize',10.5); end

% Rest card.
try, set(h.panel_rest,'Units','pixels','Position',[35 135 650 320]); end
try, set(h.text8,'Units','pixels','Position',[55 210 210 30], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.epoch_length_edit,'Units','pixels','Position',[300 204 285 38],'FontSize',10.5); end
try, set(h.text10,'Units','pixels','Position',[55 125 210 30], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.overlap_edit,'Units','pixels','Position',[300 119 285 38],'FontSize',10.5); end

% Task card.
try, set(h.task_panel,'Units','pixels','Position',[35 115 650 340]); end
try, set(h.text17,'Units','pixels','Position',[55 245 160 30], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.event_file_edit,'Units','pixels','Position',[240 240 330 38],'FontSize',10); end
try, set(h.browse_push,'Units','pixels','Position',[580 240 44 38]); end
try, set(h.text18,'Units','pixels','Position',[55 165 175 30], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.pre_stimulus_edit,'Units','pixels','Position',[240 160 330 38],'FontSize',10.5); end
try, set(h.text19,'Units','pixels','Position',[55 85 175 30], ...
        'FontSize',10.5,'FontWeight','bold','HorizontalAlignment','left'); end
try, set(h.post_stimulus_edit,'Units','pixels','Position',[240 80 330 38],'FontSize',10.5); end

% Footer buttons. GUIDE tag for Cancel is pushbutton10 in the original FIG.
try, set(h.segment_push,'Units','pixels','Position',[390 35 135 42],'FontSize',10.5); end
try, set(h.pushbutton10,'Units','pixels','Position',[540 35 135 42],'FontSize',10.5); end
end
