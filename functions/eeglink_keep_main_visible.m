function fig = eeglink_keep_main_visible(bringToFront)
%EEGLINK_KEEP_MAIN_VISIBLE Keep the persistent EEGLINK workspace visible.
% Secondary workflow forms must never hide/minimize the main Database/Tree
% workspace. bringToFront=true is intended for dialog close/return actions.
if nargin < 1, bringToFront = false; end
fig = [];
try
    cand = findall(0,'Type','figure');
    for k=1:numel(cand)
        tg=''; nm='';
        try, tg=get(cand(k),'Tag'); catch, end
        try, nm=get(cand(k),'Name'); catch, end
        if strcmpi(tg,'figure1') || contains(lower(char(nm)),'eeglink')
            % Prefer the large/main workspace, not a small EEGLINK dialog.
            try
                pos=get(cand(k),'Position');
                if pos(3) >= 1000 || contains(lower(char(nm)),'r2026a')
                    fig=cand(k); break
                end
            catch
            end
        end
    end
    if ~isempty(fig) && isgraphics(fig)
        set(fig,'Visible','on','WindowStyle','normal');
        if bringToFront, figure(fig); end
        drawnow limitrate;
    end
catch
end
end
