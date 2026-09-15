function eeglink_autofit_gui(fig)
%EEGLINK_AUTOFIT_GUI Stabilize legacy GUIDE dialogs using one Pass 25 font system.
if nargin<1 || isempty(fig) || ~isgraphics(fig), return; end
T=eeglink_theme();
try, set(fig,'Color',T.Bg); catch, end

containers=[findall(fig,'Type','uipanel'); findall(fig,'Type','uibuttongroup')];
for k=1:numel(containers)
    try
        set(containers(k),'FontName',T.FontName,'FontUnits','points','FontSize',T.FontSection);
    catch
    end
end
ctrls=findall(fig,'Type','uicontrol');
for k=1:numel(ctrls)
    try
        h=ctrls(k); st=lower(string(get(h,'Style')));
        set(h,'FontName',T.FontName,'FontUnits','points');
        if st=="text"
            set(h,'FontSize',T.FontBody);
        else
            set(h,'FontSize',T.FontControl);
        end
        % GUIDE forms often had labels/buttons sized for a smaller legacy font.
        % Keep single-line controls readable instead of clipping their last words.
        if any(st==["pushbutton","togglebutton","popupmenu","checkbox","radiobutton"])
            try
                oldUnits=get(h,'Units'); set(h,'Units','pixels'); pp=get(h,'Position');
                if pp(4)<28, pp(4)=28; set(h,'Position',pp); end
                set(h,'Units',oldUnits);
            catch
            end
        end
    catch
    end
end

% Enlarge substantial legacy dialogs before they are shown, while preserving
% relative geometry. The dedicated Pass 25 forms override this when needed.
try
    tag=string(get(fig,'Tag')); nm=lower(string(get(fig,'Name'));
catch
    tag=""; nm="";
end
isMain=contains(nm,'eeglink') && strcmpi(tag,'figure1');
if ~isMain
    try
        old=get(fig,'Units'); set(fig,'Units','pixels'); pos=get(fig,'Position');
        scr=get(groot,'ScreenSize'); n=numel(ctrls);
        if n>=12
            minW=min(800,scr(3)*0.72); minH=min(650,scr(4)*0.76);
        elseif n>=6
            minW=min(700,scr(3)*0.62); minH=min(540,scr(4)*0.66);
        else
            minW=pos(3); minH=pos(4);
        end
        if pos(3)<minW || pos(4)<minH
            kids=findall(fig,'-depth',1);
            for jj=1:numel(kids)
                try
                    if isprop(kids(jj),'Units') && ~strcmpi(get(kids(jj),'Type'),'figure')
                        set(kids(jj),'Units','normalized');
                    end
                catch
                end
            end
            pos(3)=max(pos(3),minW); pos(4)=max(pos(4),minH);
            pos(3)=min(pos(3),scr(3)*0.92); pos(4)=min(pos(4),scr(4)*0.90);
            set(fig,'Position',pos); movegui(fig,'center');
        end
        set(fig,'Units',old);
    catch
    end
end
end
