function eeglink_clear_visualization_controls(plotting_panel,fig1)
%EEGLINK_CLEAR_VISUALIZATION_CONTROLS Remove controls left by the previous view.
% Keeps the persistent main workspace/tree untouched while making each
% visualization self-contained (signal, connectivity, network, etc.).
global jRangeSlider jSlider label_time opaque;

% Hide legacy Java/native sliders if they still exist from an older view.
try, jRangeSlider.setVisible(false); catch, end
try, if isgraphics(jSlider), delete(jSlider); end; catch, end
jRangeSlider=[]; jSlider=[];

if ~isempty(plotting_panel) && isgraphics(plotting_panel)
    tags={'EEGLINK_DYN_SLIDER','EEGLINK_SIGNAL_SLIDER','EEGLINK_VIEW_CONTROL'};
    for k=1:numel(tags)
        try, delete(findall(plotting_panel,'Tag',tags{k})); catch, end
    end
end

% Remove colorbars and reset the main axes geometry; otherwise controls and
% colorbars from dynamic connectivity can remain visible under an EEG plot.
try
    f=ancestor(fig1,'figure');
    delete(findall(f,'Type','ColorBar'));
catch
end
try
    set(fig1,'Units','normalized','Position',[0.075 0.145 0.86 0.78], ...
        'Visible','on','Box','on');
    cla(fig1,'reset');
catch
end
try, if isgraphics(label_time), set(label_time,'Visible','off'); end; catch, end
try, if isgraphics(opaque), set(opaque,'Visible','off'); end; catch, end
end
