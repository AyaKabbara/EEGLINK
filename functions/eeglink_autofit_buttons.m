function eeglink_autofit_buttons(fig)
%EEGLINK_AUTOFIT_BUTTONS Reduce only clipped button captions.
% Keeps the original GUIDE layout/wording and avoids global font restyling.
if isempty(fig) || ~isgraphics(fig), return; end
btn = findall(fig,'Type','uicontrol','Style','pushbutton');
for k=1:numel(btn)
    h=btn(k);
    try
        oldUnits=h.Units; h.Units='pixels'; pos=h.Position;
        h.FontUnits='points';
        fs=h.FontSize;
        while fs>7
            ext=h.Extent;
            if ext(3) <= max(1,pos(3)-8) && ext(4) <= max(1,pos(4)-4), break; end
            fs=fs-0.5; h.FontSize=fs;
        end
        h.Units=oldUnits;
    catch
    end
end
end
