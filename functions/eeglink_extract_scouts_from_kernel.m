function Sc_timeseries=eeglink_extract_scouts_from_kernel(W,data,Scouts,sourceIdx,ScoutFunction)
%EEGLINK_EXTRACT_SCOUTS_FROM_KERNEL Atlas time series without allocating the
%full [nSources x nSamples] source matrix.
sourceIdx=double(sourceIdx(:));
nT=size(data,2);
Sc_timeseries=zeros(numel(Scouts),nT);

for sc=1:numel(Scouts)
    verts=double(Scouts(sc).Vertices(:));
    [tf,row]=ismember(verts,sourceIdx);
    row=row(tf & row>0);
    if isempty(row), continue; end

    % Only materialize the cortical rows belonging to this scout.
    F=W(row,:)*data;
    switch ScoutFunction
        case 'mean'
            Fs=mean(F,1);
        case 'std'
            Fs=std(F,[],1);
        case 'stderr'
            Fs=std(F,[],1)./sqrt(max(size(F,1),1));
        case 'rms'
            Fs=sqrt(mean(F.^2,1));
        case 'mean_norm'
            Fs=mean(abs(F),1);
        case 'max'
            [~,im]=max(abs(F),[],1);
            Fs=F(sub2ind(size(F),im,1:size(F,2)));
        case 'power'
            Fs=sqrt(mean(F.^2,1));
        case {'pca','fastpca'}
            Fc=F-mean(F,2);
            [u,~,~]=svd(Fc,'econ');
            if isempty(u), Fs=mean(F,1); else, Fs=u(:,1)'*Fc; end
        otherwise
            Fs=mean(F,1);
    end
    Sc_timeseries(sc,:)=Fs;
end
end
