function W=eeglink_threshold_matrix(C,meth,thresh)
%EEGLINK_THRESHOLD_MATRIX Threshold a symmetric weighted connectivity matrix.
C=double(C);
C(~isfinite(C))=0;
C=(C+C')/2;
C(1:size(C,1)+1:end)=0;
thresh=min(max(double(thresh),0),1);
n=size(C,1);

switch lower(char(meth))
    case 'thresh_abs'
        mx=max(abs(C(:)));
        if mx<=0, W=zeros(size(C)); return; end
        keep=abs(C)>=thresh*mx;
        W=C.*keep;
    case 'thresh_conn'
        iu=find(triu(true(n),1));
        vals=abs(C(iu));
        nEdges=numel(vals);
        nKeep=max(0,min(nEdges,round((1-thresh)*nEdges)));
        W=zeros(size(C));
        if nKeep>0
            [~,ord]=sort(vals,'descend');
            sel=iu(ord(1:nKeep));
            W(sel)=C(sel);
            W=W+W';
        end
    otherwise
        error('EEGLINK:Threshold','Unknown threshold method: %s',char(meth));
end
W(1:n+1:end)=0;
end
