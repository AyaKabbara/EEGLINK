function eeglink_layout_main_throttled(fig,tree)
%EEGLINK_LAYOUT_MAIN_THROTTLED Avoid repeated expensive relayout during resize.
persistent lastRun
nowT=tic;
if isempty(lastRun)
    lastRun=clock;
else
    dt=etime(clock,lastRun);
    if dt<0.08, return; end
    lastRun=clock;
end
eeglink_layout_main(fig,tree);
end
