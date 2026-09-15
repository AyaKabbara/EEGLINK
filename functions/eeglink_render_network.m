function eeglink_render_network(ax,C,meth,thresh,label_id,scout_labels,scout_mni,Surfmatrix,nodeMetric)
%EEGLINK_RENDER_NETWORK Fast native MATLAB 3-D network renderer.
if nargin<9, nodeMetric=[]; end
W=eeglink_threshold_matrix(C,meth,thresh);
n=size(W,1);
% Atlas coordinates may be stored as the native EEGLINK struct (.centroids)
% or, for compatibility, as an N-by-3 numeric matrix.
if isstruct(scout_mni) && isfield(scout_mni,'centroids')
    pos = double(scout_mni.centroids);
elseif isnumeric(scout_mni) && size(scout_mni,2) == 3
    pos = double(scout_mni);
else
    error('EEGLINK:AtlasCoordinates','Unsupported atlas-coordinate format.');
end
% Bundled atlas coordinates are in metres; convert to mm for the brain surface.
if max(abs(pos(:)),[],'omitnan') < 2
    pos = pos * 1000;
end
if size(pos,1) < n
    error('EEGLINK:AtlasCoordinates','Atlas has %d coordinates but network has %d ROIs.',size(pos,1),n);
elseif size(pos,1) > n
    pos = pos(1:n,:);
end

cla(ax,'reset');
hold(ax,'on');

% Brain surface
try
    tri=Surfmatrix.tri{1,2};
    coord=Surfmatrix.coord{1,2};
    trisurf(tri,coord(:,1),coord(:,2),coord(:,3), ...
        'Parent',ax,'EdgeColor','none','FaceColor',[0.78 0.78 0.80], ...
        'FaceAlpha',0.15,'FaceLighting','gouraud');
catch
end

% Edges: one line object per surviving edge, no spheres/cylinders.
[i,j]=find(triu(W~=0,1));
if ~isempty(i)
    vals=W(sub2ind(size(W),i,j));
    mx=max(abs(vals)); if mx<=0, mx=1; end
    for e=1:numel(i)
        p1=pos(i(e),:); p2=pos(j(e),:);
        lw=0.4+2.6*abs(vals(e))/mx;
        if vals(e)>=0, col=[0.86 0.12 0.20]; else, col=[0.10 0.35 0.80]; end
        plot3(ax,[p1(1) p2(1)],[p1(2) p2(2)],[p1(3) p2(3)], ...
            'Color',col,'LineWidth',lw);
    end
end

active=any(W~=0,2);
if isempty(nodeMetric)
    metric=sum(abs(W),2);
else
    metric=abs(double(nodeMetric(:)));
end
metric(~isfinite(metric))=0;
if max(metric)>min(metric)
    sizes=24+120*(metric-min(metric))/(max(metric)-min(metric));
elseif any(active)
    sizes=55*ones(n,1);
else
    sizes=24*ones(n,1);
end
sizes(~active)=12;

scatter3(ax,pos(:,1),pos(:,2),pos(:,3),sizes,'k','filled', ...
    'MarkerFaceAlpha',0.82,'MarkerEdgeColor',[0.2 0.2 0.2]);

if label_id
    idx=find(active);
    for q=1:numel(idx)
        k=idx(q);
        text(ax,pos(k,1),pos(k,2),pos(k,3),[' ' char(scout_labels{k})], ...
            'FontSize',7,'Color',[0.12 0.12 0.12],'Interpreter','none');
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
