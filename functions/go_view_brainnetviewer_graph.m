function go_view_brainnetviewer_graph(C,meth,thresh,label_id,scout_labels,scout_mni,Surfmatrix,param,compute)
% Compatibility wrapper for graph-metric visualization.
% Quantification is intentionally node-only: no connectivity edges.
C=double(C); C(~isfinite(C))=0; C=(C+C')/2;
C(1:size(C,1)+1:end)=0;
metric=eeglink_graph_metric(C,param);
eeglink_render_metric_nodes(gca,metric,scout_labels,scout_mni,Surfmatrix,label_id,'relative',thresh);
end
