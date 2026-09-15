function X = eeglink_conn_uppertri_features(A)
%EEGLINK_CONN_UPPERTRI_FEATURES Vectorize unique undirected edges per window.
% Input A: windows x ROI x ROI. Output X: windows x [ROI*(ROI-1)/2].
% Diagonal and mirrored duplicate entries are intentionally excluded.
if ndims(A)~=3 || size(A,2)~=size(A,3)
    error('EEGLINK:BNSInput','Expected dynamic connectivity as windows x ROI x ROI.');
end
n=size(A,2);
mask=triu(true(n),1);
X=zeros(size(A,1),nnz(mask),'like',A);
for w=1:size(A,1)
    M=squeeze(A(w,:,:));
    X(w,:)=M(mask);
end
end
