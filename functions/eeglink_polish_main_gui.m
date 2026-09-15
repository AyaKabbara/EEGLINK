function eeglink_polish_main_gui(fig)
% Modern, restrained EEGLINK workspace styling.
if nargin < 1 || ~ishandle(fig), return; end

bg      = [0.965 0.968 0.975];
card    = [0.995 0.995 0.997];
border  = [0.82 0.83 0.86];
textc   = [0.12 0.13 0.15];
muted   = [0.38 0.40 0.44];

set(fig,'Color',bg);

% Clean card-like panels
panels=findall(fig,'Type','uipanel');
for k=1:numel(panels)
    try
        set(panels(k),'BackgroundColor',card,'ForegroundColor',border, ...
            'HighlightColor',border,'ShadowColor',border,'BorderType','line','BorderWidth',1);
    catch
    end
end

% Consistent DPI-friendly typography
objs=findall(fig,'-property','FontUnits');
for k=1:numel(objs)
    try
        set(objs(k),'FontUnits','points');
        typ=get(objs(k),'Type');
        if strcmpi(typ,'uicontrol')
            st=get(objs(k),'Style');
            switch lower(st)
                case 'text'
                    set(objs(k),'FontSize',10.5,'ForegroundColor',textc);
                case {'edit','popupmenu','listbox'}
                    set(objs(k),'FontSize',10.5,'ForegroundColor',textc);
                case {'pushbutton','togglebutton','radiobutton','checkbox'}
                    set(objs(k),'FontSize',10.5,'ForegroundColor',textc);
            end
        end
    catch
    end
end

% Section titles
headers=findall(fig,'Style','text');
for k=1:numel(headers)
    try
        s=strtrim(string(get(headers(k),'String')));
        if any(strcmpi(s,["Database","Information","Visualization"]))
            set(headers(k),'FontSize',13,'FontWeight','bold','ForegroundColor',textc, ...
                'BackgroundColor',card,'HorizontalAlignment','left');
        end
    catch
    end
end

% Legacy image-only axes: hide oversized decoration, keep compact header icons
axs=findall(fig,'Type','axes');
for k=1:numel(axs)
    try
        ch=get(axs(k),'Children');
        if isempty(ch), continue; end
        onlyImages=all(arrayfun(@(x) strcmpi(get(x,'Type'),'image'),ch));
        if onlyImages
            pos=get(axs(k),'Position');
            if numel(pos)>=4 && (pos(3)>0.08 || pos(4)>0.08)
                set(axs(k),'Visible','off');
                set(ch,'Visible','off');
            else
                set(axs(k),'Visible','off','Color','none');
                set(ch,'Visible','on');
            end
        end
    catch
    end
end

% Tree should fill the Database card, not float as a narrow box
try
    trees=findall(fig,'Type','uitree');
    if ~isempty(trees)
        tr=trees(1);
        set(tr,'Units','normalized','Position',[0.035 0.055 0.93 0.80]);
        try set(tr,'FontSize',11.5); catch, end
    end
catch
end

% Information area: clean text/background
for k=1:numel(panels)
    try
        tx=findall(panels(k),'Style','text');
        ss=string.empty;
        for j=1:numel(tx), ss(end+1)=strtrim(string(get(tx(j),'String'))); end %#ok<AGROW>
        if any(strcmpi(ss,'Information'))
            for j=1:numel(tx)
                s=strtrim(string(get(tx(j),'String')));
                if ~strcmpi(s,'Information')
                    set(tx(j),'FontSize',10.5,'ForegroundColor',textc,'BackgroundColor',card);
                end
            end
        end
    catch
    end
end

% Data axes only: calmer plotting style
axs=findall(fig,'Type','axes');
for k=1:numel(axs)
    try
        ch=get(axs(k),'Children');
        isImageOnly=~isempty(ch) && all(arrayfun(@(x) strcmpi(get(x,'Type'),'image'),ch));
        if ~isImageOnly && strcmpi(get(axs(k),'Visible'),'on')
            set(axs(k),'Color','white','FontUnits','points','FontSize',10.5, ...
                'XColor',muted,'YColor',muted,'Box','on');
        end
    catch
    end
end

drawnow;
end
