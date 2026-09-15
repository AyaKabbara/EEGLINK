function eeglink_layout_import_form(fig)
if nargin<1 || isempty(fig) || ~ishandle(fig), return; end
h=guidata(fig);
if isempty(h), return; end

bg=[0.965 0.970 0.978]; card=[1 1 1]; edge=[0.84 0.86 0.89]; ink=[0.12 0.14 0.17];
set(fig,'Color',bg,'Units','pixels','Position',[520 280 560 430],'Resize','off');

try, set(h.axes1,'Visible','off'); catch, end
try, set(h.text12,'String','Import EEG','Units','normalized','Position',[0.06 0.88 0.55 0.07], ...
        'FontUnits','points','FontSize',16,'FontWeight','bold','ForegroundColor',ink, ...
        'BackgroundColor',bg,'HorizontalAlignment','left'); end
try, set(h.uipanel2,'Units','normalized','Position',[0.06 0.20 0.88 0.64], ...
        'BackgroundColor',card,'BorderType','line','HighlightColor',edge); end

% Labels
labels={'text8',[0.07 0.77 0.25 0.08]; 'text9',[0.07 0.56 0.25 0.08]; ...
        'text11',[0.07 0.35 0.25 0.08]; 'text10',[0.07 0.14 0.25 0.08]};
for k=1:size(labels,1)
    try
        set(h.(labels{k,1}),'Units','normalized','Position',labels{k,2}, ...
            'FontUnits','points','FontSize',10.5,'FontWeight','bold', ...
            'ForegroundColor',ink,'BackgroundColor',card,'HorizontalAlignment','left');
    catch
    end
end

try, set(h.popupmenu1,'Units','normalized','Position',[0.34 0.75 0.58 0.10], ...
        'FontUnits','points','FontSize',10.5,'BackgroundColor','white'); end
try, set(h.eegfile_edit,'Units','normalized','Position',[0.34 0.54 0.49 0.11], ...
        'FontUnits','points','FontSize',10.5,'BackgroundColor','white'); end
try, set(h.push_browse_eeg,'Units','normalized','Position',[0.85 0.54 0.07 0.11]); end
try, set(h.channels_edit,'Units','normalized','Position',[0.34 0.33 0.49 0.11], ...
        'FontUnits','points','FontSize',10.5,'BackgroundColor','white'); end
try, set(h.push_browseChannels,'Units','normalized','Position',[0.85 0.33 0.07 0.11]); end
try, set(h.samplingrate_edit,'Units','normalized','Position',[0.34 0.12 0.49 0.11], ...
        'FontUnits','points','FontSize',10.5,'BackgroundColor','white'); end

try, set(h.push_cancel,'Units','normalized','Position',[0.59 0.065 0.15 0.09], ...
        'FontUnits','points','FontSize',10.5); end
try, set(h.push_add,'String','Import','Units','normalized','Position',[0.77 0.065 0.17 0.09], ...
        'FontUnits','points','FontSize',10.5,'FontWeight','bold'); end

drawnow;
movegui(fig,'center');
end
