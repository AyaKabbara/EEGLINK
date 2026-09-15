function go_view_brainnetviewer_eeg(C,meth,thresh,label_id,scout_labels,scout_mni,Surfmatrix)
% Compatibility wrapper: EEGLINK now uses its native fast renderer.
eeglink_render_network(gca,C,meth,thresh,label_id,scout_labels,scout_mni,Surfmatrix,[]);
end
