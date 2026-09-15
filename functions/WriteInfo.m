function WriteInfo(eegS,srate,subjname,info_panel,scalp)
%WRITEINFO Display current subject/signal information.
if isempty(info_panel) || ~isgraphics(info_panel), return; end
numSamples=size(eegS,2);
numElec=size(eegS,1);
if scalp==1
    typeText='Scalp-level signals';
    countLabel='Electrodes';
else
    typeText='Source-level signals';
    countLabel='ROIs';
end
eeglink_write_info_panel(info_panel, ...
    {'Subject','Type',countLabel,'Samples','Sampling rate'}, ...
    {char(string(subjname)),typeText,sprintf('%d',numElec), ...
     sprintf('%d',numSamples),sprintf('%g Hz',srate)});
end
