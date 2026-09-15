function [source_grid,W] = eeglink_inverse_solution(L,data,InvMeth,noisecov,datacov,applyData)
% Linear inverse solutions for oriented EEG leadfields.
% applyData=false computes only the imaging kernel W. This is important for
% long epochs: a 15k-source x many-sample source matrix can consume several GB.
if nargin<6 || isempty(applyData), applyData=true; end
L=double(L); data=double(data); [nChan,nSrc]=size(L);

if nargin<4 || isempty(noisecov) || any(size(noisecov)~=[nChan nChan]) || any(~isfinite(noisecov(:)))
    noisecov=eye(nChan);
else
    noisecov=double(noisecov);
end
if nargin<5 || isempty(datacov) || any(size(datacov)~=[nChan nChan]) || any(~isfinite(datacov(:)))
    datacov=cov(data.');
else
    datacov=double(datacov);
end

noisecov=(noisecov+noisecov')/2;
datacov=(datacov+datacov')/2;
noisecov=noisecov+eye(nChan)*max(eps,1e-8*trace(noisecov)/max(nChan,1));
datacov=datacov+eye(nChan)*max(eps,1e-8*trace(datacov)/max(nChan,1));

depth=sqrt(sum(L.^2,1));
good=depth>eps & isfinite(depth);
if any(good), depth(~good)=median(depth(good)); else, depth(:)=1; end
rdiag=1./max(depth,eps);
rdiag=rdiag./max(median(rdiag(isfinite(rdiag))),eps);
R=spdiags(rdiag(:).^2,0,nSrc,nSrc);

lambda=.05;
A=L*R*L';
reg=lambda*trace(A)/max(nChan,1);
if ~isfinite(reg) || reg<=0, reg=lambda; end
K=R*L'/(A+reg*noisecov);

switch InvMeth
    case 1 % wMNE
        W=K;
    case 2 % sLORETA-style standardized MNE
        % diag(K*L) without forming the huge nSource-by-nSource resolution matrix.
        % K is [nSource x nChan] and L' is [nSource x nChan].
        rv=sum(K.*L.',2);
        W=spdiags(1./sqrt(max(rv,eps)),0,nSrc,nSrc)*K;
    case 3 % dSPM
        nv=sum((K*noisecov).*K,2);
        W=spdiags(1./sqrt(max(nv,eps)),0,nSrc,nSrc)*K;
    case 4 % GLS
        [U,S,~]=svd(noisecov,'econ');
        d=diag(S); d=max(d,max(d)*1e-10);
        Q=diag(1./sqrt(d))*U';
        Lw=Q*L; Dw=Q*data;
        Aw=Lw*R*Lw';
        regw=lambda*trace(Aw)/max(nChan,1);
        Kw=R*Lw'/(Aw+regw*eye(nChan));
        W=Kw*Q;
        if applyData, source_grid=Kw*Dw; else, source_grid=[]; end
        return
    case 5 % LCMV
        Cinv=pinv(datacov);
        W=zeros(nSrc,nChan);
        for i=1:nSrc
            li=L(:,i); den=li'*Cinv*li;
            if abs(den)>eps, W(i,:)=(li'*Cinv)/den; end
        end
    case 6 % eLORETA-like iterative reweighting
        w=ones(nSrc,1);
        for it=1:20
            Ri=spdiags(w.^2,0,nSrc,nSrc);
            Ai=L*Ri*L';
            regi=lambda*trace(Ai)/max(nChan,1);
            T=(Ai+regi*noisecov)\eye(nChan);
            q=sum((L'*T).*L',2);
            wn=1./sqrt(max(q,eps));
            wn=wn./max(median(wn(isfinite(wn))),eps);
            if norm(wn-w)/(norm(w)+eps)<1e-4, w=wn; break; end
            w=wn;
        end
        Ri=spdiags(w.^2,0,nSrc,nSrc);
        Ai=L*Ri*L';
        regi=lambda*trace(Ai)/max(nChan,1);
        W=Ri*L'/(Ai+regi*noisecov);
    otherwise
        error('EEGLINK:InverseMethod','Unknown inverse method index: %d',InvMeth);
end
if applyData
    source_grid=W*data;
else
    source_grid=[];
end
end
