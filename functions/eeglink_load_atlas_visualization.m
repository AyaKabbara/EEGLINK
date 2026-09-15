function [scout_labels,scout_mni,Surfmatrix]=eeglink_load_atlas_visualization(nROI)
%EEGLINK_LOAD_ATLAS_VISUALIZATION Load bundled labels/MNI coordinates/surface.
switch nROI
    case 68
        S1=load(eeglink_data_path('visualization/desikan/desikan_labels.mat'));
        S2=load(eeglink_data_path('visualization/desikan/desikan_mni_icbm.mat'));
    case 148
        S1=load(eeglink_data_path('visualization/destrieux/destrieux_labels.mat'));
        S2=load(eeglink_data_path('visualization/destrieux/destrieux_mni_icbm.mat'));
    case 210
        S1=load(eeglink_data_path('visualization/brainnetome/brainnetome_labels.mat'));
        S2=load(eeglink_data_path('visualization/brainnetome/brainnetome_mni_icbm.mat'));
    otherwise
        error('EEGLINK:AtlasVisualization','No bundled visualization atlas for %d ROIs.',nROI);
end
f=fieldnames(S1); scout_labels=S1.(f{1});
if isstring(scout_labels), scout_labels=cellstr(scout_labels); end
if ischar(scout_labels), scout_labels=cellstr(scout_labels); end
f=fieldnames(S2); scout_mni=S2.(f{1});
S3=load(eeglink_data_path('visualization/Surfmatrix_icbm.mat'));
f=fieldnames(S3); Surfmatrix=S3.(f{1});
end
