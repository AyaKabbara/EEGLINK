function eeglink_preprocess_form(node, tree)
% EEGLINK native preprocessing settings (EEGLAB + ICLabel)
[depOK,depMsg]=eeglink_prepare_eeglab(true);
if ~depOK
    errordlg(depMsg,'EEGLINK - EEGLAB dependency'); return;
end
T=eeglink_theme();
f=figure('Name','EEG Preprocessing','NumberTitle','off','MenuBar','none','ToolBar','none', ...
    'Color',T.Bg,'Units','pixels','Position',[260 55 720 790], ...
    'Resize','off','WindowStyle','normal');
movegui(f,'center');

eeglink_apply_modern_style(f);

uicontrol(f,'Style','text','String','EEG Preprocessing','FontName',T.FontName,'FontUnits','points', ...
    'FontSize',17,'FontWeight','bold','HorizontalAlignment','left', ...
    'ForegroundColor',T.Navy,'BackgroundColor',T.Bg,'Position',[38 742 620 32]);
uicontrol(f,'Style','text','String','EEGLAB + ICLabel','FontName',T.FontName,'FontUnits','points', ...
    'FontSize',10.5,'HorizontalAlignment','left','ForegroundColor',T.Muted, ...
    'BackgroundColor',T.Bg,'Position',[38 715 620 22]);

p1=uipanel(f,'Title','Filtering','FontName',T.FontName,'FontUnits','points','FontSize',11,'FontWeight','bold', ...
    'Units','pixels','Position',[38 590 644 112],'BackgroundColor',T.Card);
label(p1,'High-pass (Hz)',24,54,150); hp=editbox(p1,'1',180,51,110);
label(p1,'Low-pass (Hz)',330,54,140); lp=editbox(p1,'40',470,51,120);
notch=uicontrol(p1,'Style','checkbox','String','Notch filter','Value',0,'FontName',T.FontName,'FontUnits','points', ...
    'FontSize',10.5,'Position',[24 15 140 26],'BackgroundColor',T.Card);
label(p1,'Frequency (Hz)',180,18,135); nf=editbox(p1,'50',318,15,95);

p2=uipanel(f,'Title','Bad channels & reference','FontName',T.FontName,'FontUnits','points','FontSize',11,'FontWeight','bold', ...
    'Units','pixels','Position',[38 440 644 138],'BackgroundColor',T.Card);
bad=uicontrol(p2,'Style','checkbox','String','Automatic bad-channel detection','Value',1, ...
    'FontName',T.FontName,'FontUnits','points','FontSize',10.5,'Position',[24 78 290 27],'BackgroundColor',T.Card);
label(p2,'Robust threshold (MAD)',24,39,190); madbox=editbox(p2,'3',215,36,82);
label(p2,'Reference',330,39,100);
ref=uicontrol(p2,'Style','popupmenu','String',{'Average reference','Keep current reference'}, ...
    'FontName',T.FontName,'FontUnits','points','FontSize',10.5,'Position',[428 35 170 30], ...
    'BackgroundColor','white');

p3=uipanel(f,'Title','ICA & ICLabel','FontName',T.FontName,'FontUnits','points','FontSize',11,'FontWeight','bold', ...
    'Units','pixels','Position',[38 205 644 222],'BackgroundColor',T.Card);
runica=uicontrol(p3,'Style','checkbox','String','Run ICA (extended Infomax)','Value',1, ...
    'FontName',T.FontName,'FontUnits','points','FontSize',10.5,'Position',[24 164 270 27],'BackgroundColor',T.Card);
uicontrol(p3,'Style','text','String','Automatically reject ICs when probability ≥', ...
    'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',10.5, ...
    'ForegroundColor',T.Text,'BackgroundColor',T.Card,'Position',[24 132 390 24]);

[eye,eyet]=rowcheck(p3,'Eye',1,'0.80',24,95);
[mus,must]=rowcheck(p3,'Muscle',1,'0.80',220,95);
[heart,heartt]=rowcheck(p3,'Heart',0,'0.90',416,95);
[linec,linet]=rowcheck(p3,'Line noise',0,'0.90',24,57);
[chanc,chant]=rowcheck(p3,'Channel noise',0,'0.90',220,57);
interp=uicontrol(p3,'Style','checkbox','String','Interpolate detected bad channels after ICA','Value',1, ...
    'FontName',T.FontName,'FontUnits','points','FontSize',10.5,'Position',[24 18 360 27],'BackgroundColor',T.Card);

uicontrol(f,'Style','text','String','Segmentation / epoching is handled separately in EEGLINK.', ...
    'HorizontalAlignment','left','FontName',T.FontName,'FontUnits','points','FontSize',9.5, ...
    'ForegroundColor',T.Muted,'BackgroundColor',T.Bg,'Position',[40 164 600 24]);

uicontrol(f,'Style','pushbutton','String','Cancel','FontName',T.FontName,'FontUnits','points','FontSize',10.5, ...
    'Position',[450 92 100 42],'Callback',@(~,~)close(f));
uicontrol(f,'Style','pushbutton','String','Run preprocessing','FontName',T.FontName,'FontUnits','points','FontSize',10.5, ...
    'FontWeight','bold','ForegroundColor',[1 1 1],'BackgroundColor',T.Accent, ...
    'Position',[562 92 120 42],'Callback',@run_cb);

    function run_cb(~,~)
        S.highpass=str2double(hp.String); S.lowpass=str2double(lp.String);
        S.notch=logical(notch.Value); S.notchFreq=str2double(nf.String);
        S.detectBad=logical(bad.Value); S.badMAD=str2double(madbox.String);
        S.averageReference=(ref.Value==1); S.runICA=logical(runica.Value);
        S.rejectEye=logical(eye.Value); S.eyeThreshold=str2double(eyet.String);
        S.rejectMuscle=logical(mus.Value); S.muscleThreshold=str2double(must.String);
        S.rejectHeart=logical(heart.Value); S.heartThreshold=str2double(heartt.String);
        S.rejectLine=logical(linec.Value); S.lineThreshold=str2double(linet.String);
        S.rejectChannel=logical(chanc.Value); S.channelThreshold=str2double(chant.String);
        S.interpolate=logical(interp.Value);
        if any(isnan([S.highpass S.lowpass S.badMAD])) || S.highpass<0 || S.lowpass<=S.highpass
            errordlg('Please check the preprocessing parameter values.','EEGLINK'); return;
        end
        try
            eeglink_run_preprocessing(node,tree,S);
            if isgraphics(f), close(f); end
            eeglink_focus_main();
        catch ME
            errordlg(sprintf('Preprocessing failed:\n%s',ME.message),'EEGLINK');
        end
    end
end

function label(parent,s,x,y,w)
T=eeglink_theme();
uicontrol(parent,'Style','text','String',s,'HorizontalAlignment','left', ...
    'FontName',T.FontName,'FontUnits','points','FontSize',10.5,'Position',[x y w 24], ...
    'ForegroundColor',T.Text,'BackgroundColor',T.Card);
end
function h=editbox(parent,s,x,y,w)
T=eeglink_theme();
h=uicontrol(parent,'Style','edit','String',s,'FontName',T.FontName,'FontUnits','points','FontSize',10.5, ...
    'BackgroundColor','white','HorizontalAlignment','left','Position',[x y w 30]);
end
function [c,e]=rowcheck(parent,s,v,t,x,y)
T=eeglink_theme();
c=uicontrol(parent,'Style','checkbox','String',s,'Value',v,'FontName',T.FontName,'FontUnits','points','FontSize',10.5, ...
    'Position',[x y 105 27],'BackgroundColor',T.Card);
e=uicontrol(parent,'Style','edit','String',t,'FontName',T.FontName,'FontUnits','points','FontSize',10.5, ...
    'BackgroundColor','white','Position',[x+110 y 62 29]);
end
