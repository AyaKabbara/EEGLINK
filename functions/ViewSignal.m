function ViewSignal(eeg,fig1,plotting_panel)
%VIEWSIGNAL Readable R2026a-safe overview of EEG/source time series.
% The analysis data are never decimated or changed; only the display is.
global jRangeSlider jSlider;

if isempty(eeg), return; end
set(plotting_panel,'Visible','on');
eeglink_clear_visualization_controls(plotting_panel,fig1);

numberSamples=size(eeg,2);
% Show a readable window rather than compressing a long recording into a
% black block. Epochs shorter than this are shown in full.
windowSamples=min(numberSamples,10000);

% Use a native MATLAB slider (not JAVACOMPONENT) for long recordings.
if numberSamples>windowSamples
    maxStart=max(1,numberSamples-windowSamples+1);
    jSlider=uicontrol('Parent',plotting_panel,'Style','slider','Units','normalized', ...
        'Position',[0.20 0.055 0.60 0.032],'Min',1,'Max',maxStart,'Value',1, ...
        'Tag','EEGLINK_SIGNAL_SLIDER','BackgroundColor',[0.96 0.97 0.99]);
    if maxStart>1
        set(jSlider,'SliderStep',[min(windowSamples/4/maxStart,1) min(windowSamples/maxStart,1)]);
    end
    uicontrol('Parent',plotting_panel,'Style','text','Units','normalized', ...
        'Position',[0.075 0.050 0.12 0.040],'String','Samples 1–', ...
        'HorizontalAlignment','right','Tag','EEGLINK_SIGNAL_SLIDER', ...
        'FontName','Segoe UI','FontSize',9,'BackgroundColor',[1 1 1], ...
        'ForegroundColor',[0.35 0.40 0.48]);
    hRange=uicontrol('Parent',plotting_panel,'Style','text','Units','normalized', ...
        'Position',[0.805 0.050 0.15 0.040], ...
        'String',sprintf('%d / %d',windowSamples,numberSamples), ...
        'HorizontalAlignment','left','Tag','EEGLINK_SIGNAL_SLIDER', ...
        'FontName','Segoe UI','FontSize',9,'BackgroundColor',[1 1 1], ...
        'ForegroundColor',[0.35 0.40 0.48]);
    set(jSlider,'Callback',@(src,~)slider_change(src,eeg,fig1,windowSamples,hRange));
end

plot_window_fast(fig1,eeg,1,windowSamples);
end

function slider_change(src,eegS,ax,windowSamples,hRange)
lo=max(1,round(get(src,'Value')));
hi=min(size(eegS,2),lo+windowSamples-1);
lo=max(1,hi-windowSamples+1);
try, set(src,'Value',lo); catch, end
plot_window_fast(ax,eegS,lo,hi);
try, set(hRange,'String',sprintf('%d–%d / %d',lo,hi,size(eegS,2))); catch, end
end

function plot_window_fast(ax,eegS,lo,hi)
% Channel/ROI mean gives a legible overview and matches the historical
% "Averaged Value" interpretation used by EEGLINK's main panel.
segment=double(eegS(:,lo:hi));
y=mean(segment,1,'omitnan');
n=numel(y);
maxDisplaySamples=6000;
step=max(1,ceil(n/maxDisplaySamples));
idxLocal=1:step:n;
idx=lo-1+idxLocal;

cla(ax,'reset');
plot(ax,idx,y(idxLocal),'k','LineWidth',0.65);
grid(ax,'on');
set(ax,'Color',[1 1 1],'Box','off','GridLineStyle','-', ...
    'YColor',[0.15 0.18 0.22],'XColor',[0.15 0.18 0.22], ...
    'FontName','Segoe UI','FontSize',9,'TickDir','out');
axis(ax,'tight');
ylabel(ax,'Channel-mean amplitude (\muV)');
xlabel(ax,'Sample');
title(ax,sprintf('Signal overview  •  samples %d–%d of %d',lo,hi,size(eegS,2)), ...
    'FontName','Segoe UI','FontSize',11,'FontWeight','bold');
drawnow limitrate nocallbacks;
end
