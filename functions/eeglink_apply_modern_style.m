function eeglink_apply_modern_style(fig)
%EEGLINK_APPLY_MODERN_STYLE Apply the Pass 25 visual system to a legacy form.
if nargin<1 || isempty(fig) || ~isgraphics(fig), return; end
T=eeglink_theme();
try
    set(fig,'Color',T.Bg,'WindowStyle','normal','NumberTitle','off');
catch
end

% Panels: one card white, one border grey, one typography system.
p=findall(fig,'Type','uipanel');
for k=1:numel(p)
    try
        set(p(k),'BackgroundColor',T.Card,'ForegroundColor',T.Text, ...
            'HighlightColor',T.Border,'ShadowColor',T.Border, ...
            'BorderType','line','BorderWidth',1, ...
            'FontName',T.FontName,'FontUnits','points','FontSize',T.FontSection);
    catch
    end
end
bgroups=findall(fig,'Type','uibuttongroup');
for k=1:numel(bgroups)
    try
        set(bgroups(k),'BackgroundColor',T.Card,'ForegroundColor',T.Text, ...
            'HighlightColor',T.Border,'ShadowColor',T.Border, ...
            'FontName',T.FontName,'FontUnits','points','FontSize',T.FontSection);
    catch
    end
end

c=findall(fig,'Type','uicontrol');
for k=1:numel(c)
    try
        h=c(k); st=lower(string(get(h,'Style')));
        set(h,'FontName',T.FontName,'FontUnits','points');
        switch st
            case "text"
                set(h,'FontSize',T.FontBody,'ForegroundColor',T.Text, ...
                    'BackgroundColor',local_parent_bg(h,T));
            case "edit"
                set(h,'FontSize',T.FontControl,'ForegroundColor',T.Text, ...
                    'BackgroundColor',T.Edit);
            case {"popupmenu","listbox"}
                set(h,'FontSize',T.FontControl,'ForegroundColor',T.Text, ...
                    'BackgroundColor',T.Edit);
            case {"pushbutton","togglebutton"}
                set(h,'FontSize',T.FontControl,'ForegroundColor',T.Text, ...
                    'BackgroundColor',T.CardAlt,'FontWeight','normal');
            case {"checkbox","radiobutton"}
                set(h,'FontSize',T.FontControl,'ForegroundColor',T.Text, ...
                    'BackgroundColor',local_parent_bg(h,T));
            otherwise
                set(h,'FontSize',T.FontControl);
        end
    catch
    end
end

a=findall(fig,'Type','axes');
for k=1:numel(a)
    try
        set(a(k),'FontName',T.FontName,'FontUnits','points','FontSize',T.FontSmall, ...
            'Color',T.Card,'XColor',T.Muted,'YColor',T.Muted,'Box','off');
    catch
    end
end
end

function bg=local_parent_bg(h,T)
bg=T.Card;
try
    p=get(h,'Parent');
    if isgraphics(p) && isprop(p,'BackgroundColor'), bg=get(p,'BackgroundColor'); end
catch
end
end
