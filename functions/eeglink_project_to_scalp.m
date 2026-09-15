function posProj = eeglink_project_to_scalp(pos, scalpVertices)
% Project electrodes to nearest scalp vertices.
pos = double(pos); scalpVertices = double(scalpVertices); posProj = pos;
V = scalpVertices(all(isfinite(scalpVertices),2),:);
if isempty(V), return; end
for k=1:size(pos,1)
    if ~all(isfinite(pos(k,:))), continue; end
    d2 = sum((V-pos(k,:)).^2,2);
    [~,i] = min(d2);
    posProj(k,:) = V(i,:);
end
end
