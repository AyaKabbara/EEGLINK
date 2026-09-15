function eeglink_focus_main()
%EEGLINK_FOCUS_MAIN Keep the EEGLINK workspace visible after dialogs/actions.
% GUIDE modal dialogs and uiwait flows can leave the main workspace behind
% another MATLAB window.  This helper restores the main window without
% changing the scientific state.
global handelll;
fig=[];
try
    if isstruct(handelll) && isfield(handelll,'figure1') && isgraphics(handelll.figure1)
        fig=handelll.figure1;
    end
catch
end
if isempty(fig)
    figs=findall(0,'Type','figure');
    for k=1:numel(figs)
        try
            nm=string(get(figs(k),'Name'));
            if contains(lower(nm),'eeglink') || strcmpi(nm,'EEGLink')
                fig=figs(k); break
            end
        catch
        end
    end
end
if isempty(fig) || ~isgraphics(fig), return; end
try, set(fig,'Visible','on','WindowStyle','normal'); catch, end
try, figure(fig); catch, end
try, drawnow; catch, end
end
