function v=eeglink_graph_metric(W,param)
%EEGLINK_GRAPH_METRIC Core graph measures implemented inside EEGLINK.
% Strength, degree, weighted clustering and weighted betweenness require no BCT.
% Connector/provincial hub measures use BCT community detection when selected.

W=double(W); W(~isfinite(W))=0; W=(W+W')/2;
n=size(W,1); W(1:n+1:end)=0;
A=abs(W);

switch upper(char(param))
    case 'STR'
        v=sum(A,2);

    case 'DEG'
        v=sum(A>0,2);

    case 'CC'
        % Onnela weighted clustering for undirected weighted graphs.
        mx=max(A(:));
        if mx<=0, v=zeros(n,1); return; end
        S=(A./mx).^(1/3);
        k=sum(A>0,2);
        cyc3=diag(S*S*S);
        den=k.*(k-1);
        v=zeros(n,1);
        good=den>0;
        v(good)=cyc3(good)./den(good);

    case 'BC'
        % Weighted Brandes betweenness. Connectivity weights are converted
        % to distances as 1/|w|, matching standard weighted-network practice.
        v=local_weighted_betweenness(A);

    case {'CON','PROV'}
        [ok,msg]=eeglink_prepare_bct(true);
        if ~ok, error('EEGLINK:BCTMissing','%s',msg); end
        % Repeated Louvain + consensus for stable modules.
        reps=50; M=zeros(n,reps);
        for r=1:reps, M(:,r)=community_louvain(A); end
        D=agreement(M)./reps;
        Ci=consensus_und(D,0.5,50);
        if strcmpi(param,'CON')
            v=participation_coef(A,Ci);
        else
            v=module_degree_zscore(A,Ci);
        end
    otherwise
        error('EEGLINK:GraphMetric','Unknown graph metric: %s',char(param));
end
v=double(v(:));
v(~isfinite(v))=0;
end

function BC=local_weighted_betweenness(A)
n=size(A,1);
BC=zeros(n,1);
L=inf(n); L(A>0)=1./A(A>0); L(1:n+1:end)=0;

for s=1:n
    S=zeros(1,n); sp=0;
    P=cell(n,1);
    sigma=zeros(n,1); sigma(s)=1;
    dist=inf(n,1); dist(s)=0;
    visited=false(n,1);

    for iter=1:n
        tmp=dist; tmp(visited)=inf;
        [du,v]=min(tmp);
        if isinf(du), break; end
        visited(v)=true; sp=sp+1; S(sp)=v;
        neigh=find(A(v,:)>0 & ~visited');
        for w=neigh
            alt=dist(v)+L(v,w);
            if alt < dist(w)-1e-12
                dist(w)=alt;
                sigma(w)=sigma(v);
                P{w}=v;
            elseif abs(alt-dist(w))<=1e-12
                sigma(w)=sigma(w)+sigma(v);
                P{w}(end+1)=v;
            end
        end
    end

    delta=zeros(n,1);
    for ii=sp:-1:1
        w=S(ii);
        for v=P{w}
            if sigma(w)>0
                delta(v)=delta(v)+(sigma(v)/sigma(w))*(1+delta(w));
            end
        end
        if w~=s, BC(w)=BC(w)+delta(w); end
    end
end
BC=BC/2; % undirected graph
end
