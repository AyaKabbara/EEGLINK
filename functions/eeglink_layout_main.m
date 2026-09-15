function eeglink_layout_main(fig,tree)
if nargin<1 || isempty(fig) || ~ishandle(fig), return; end
if nargin<2, tree=[]; end
bg=[.965 .970 .978]; card=[1 1 1]; edge=[.86 .88 .91]; ink=[.12 .14 .17];
try
    set(fig,'Color',bg,'Units','pixels'); fp=get(fig,'Position');
    if fp(3)<1100 || fp(4)<700, fp(3)=max(fp(3),1100); fp(4)=max(fp(4),700); set(fig,'Position',fp); end
catch, end
h=guidata(fig); if isempty(h), return; end
try, set(h.uipanel4,'Units','normalized','Position',[.015 .405 .315 .565],'BackgroundColor',card,'BorderType','line','HighlightColor',edge); end
try, set(h.uipanel19,'Units','normalized','Position',[.015 .03 .315 .355],'BackgroundColor',card,'BorderType','line','HighlightColor',edge); end
try, set(h.uipanel6,'Units','normalized','Position',[.345 .03 .64 .94],'BackgroundColor',card,'BorderType','line','HighlightColor',edge); end
for nm={'axes2','axes7','axes8','axes9','uipanel26','uipanel27','uipanel29'}
    try, set(h.(nm{1}),'Visible','off'); catch, end
end
try, set(h.text21,'String','Database','Units','normalized','Position',[.035 .94 .7 .04],'FontUnits','points','FontSize',13,'FontWeight','bold','ForegroundColor',ink,'BackgroundColor',card,'HorizontalAlignment','left'); end
try, set(h.text22,'String','Information','Units','normalized','Position',[.035 .89 .7 .07],'FontUnits','points','FontSize',13,'FontWeight','bold','ForegroundColor',ink,'BackgroundColor',card,'HorizontalAlignment','left'); end
try, set(h.text10,'String','Visualization','Units','normalized','Position',[.03 .945 .5 .035],'FontUnits','points','FontSize',13,'FontWeight','bold','ForegroundColor',ink,'BackgroundColor',card,'HorizontalAlignment','left'); end
try, set(h.plot_panel,'Units','normalized','Position',[.025 .035 .95 .89],'BackgroundColor',card,'BorderType','none'); end
try, set(h.info_panel,'Units','normalized','Position',[.035 .06 .93 .79],'BackgroundColor',card,'BorderType','none'); end
try
    if isempty(tree), global tree; end
    if ~isempty(tree) && isa(tree,'EEGLinkTree') && ~isempty(tree.UI) && isvalid(tree.UI)
        tree.UI.Parent=h.uipanel4;
        eeglink_fit_tree_to_panel(tree,h.uipanel4);
        tree.UI.FontSize=12; tree.UI.Visible='on';
    end
catch, end
end
