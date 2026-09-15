function eeglink_render_metric_nodes(ax,metric,scout_labels,scout_mni,Surfmatrix,showLabels,mode,thr)
%EEGLINK_RENDER_METRIC_NODES Render graph metrics as node-only brain maps.
% No connectivity edges are shown. Node size and color encode metric value.
if nargin<7 || isempty(mode), mode='relative'; end
if nargin<8 || isempty(thr), thr=0.90; end

metric=double(metric(:));
metric(~isfinite(metric))=0;
n=numel(metric);
if isstruct(scout_mni) && isfield(scout_mni,'centroids')
    pos = double(scout_mni.centroids);
elseif isnumeric(scout_mni) && size(scout_mni,2) == 3
    pos = double(scout_mni);
else
    error('EEGLINK:AtlasCoordinates','Unsupported atlas-coordinate format.');
end
if max(abs(pos(:)),[],'omitnan') < 2
    pos = pos * 1000;
end

cla(ax,'reset');
hold(ax,'on');

% Brain surface.
try
    tri=Surfmatrix.tri{1,2};
    coord=Surfmatrix.coord{1,2};
    trisurf(tri,coord(:,1),coord(:,2),coord(:,3), ...
        'Parent',ax,'EdgeColor','none','FaceColor',[0.80 0.80 0.82], ...
        'FaceAlpha',0.16,'FaceLighting','gouraud');
catch
end

vals=abs(metric);
mx=max(vals);
if mx<=0
    keep=false(n,1);
else
    switch lower(mode)
        case 'relative'
            keep=vals >= thr*mx;
        case 'toppercent'
            pct=min(max(thr,0),1);
            nKeep=max(1,round(pct*n));
            [~,ord]=sort(vals,'descend');
            keep=false(n,1); keep(ord(1:nKeep))=true;
        otherwise
            keep=true(n,1);
    end
end

% Scale all nodes by the metric, but only retained nodes are visible.
sizes=zeros(n,1);
if any(keep)
    vk=vals(keep);
    lo=min(vk); hi=max(vk);
    if hi>lo
        sizes(keep)=40 + 220*(vk-lo)/(hi-lo);
    else
        sizes(keep)=100;
    end
end

idx=find(keep);
if ~isempty(idx)
    scatter3(ax,pos(idx,1),pos(idx,2),pos(idx,3),sizes(idx),metric(idx), ...
        'filled','MarkerEdgeColor',[0.15 0.15 0.15],'LineWidth',0.6);
    colormap(ax,'parula');
    cb=colorbar(ax);
    cb.Label.String='Metric value';
end

if showLabels
    for q=1:numel(idx)
        k=idx(q);
        text(ax,pos(k,1),pos(k,2),pos(k,3),[' ' char(scout_labels{k})], ...
            'FontSize',8,'Color',[0.10 0.10 0.10],'Interpreter','none');
    end
end

axis(ax,'equal'); axis(ax,'off'); grid(ax,'off');
view(ax,0,90);
try, camlight(ax,'headlight'); catch, end
try, material(ax,'dull'); catch, end
rotate3d(ancestor(ax,'figure'),'on');
hold(ax,'off');
drawnow limitrate nocallbacks;
end
