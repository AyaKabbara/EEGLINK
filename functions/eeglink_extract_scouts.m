function Sc_timeseries = eeglink_extract_scouts(source_grid,Scouts,ScoutFunction)
if strcmp(ScoutFunction,'none'), Sc_timeseries=source_grid; return; end
Sc_timeseries=zeros(numel(Scouts),size(source_grid,2));
for sc=1:numel(Scouts)
    idx=Scouts(sc).Vertices; idx=idx(idx>=1 & idx<=size(source_grid,1));
    if isempty(idx), continue; end
    F=source_grid(idx,:);
    switch ScoutFunction
        case 'mean', Fs=mean(F,1);
        case 'std', Fs=std(F,[],1);
        case 'stderr', Fs=std(F,[],1)./sqrt(max(size(F,1),1));
        case 'rms', Fs=sqrt(mean(F.^2,1));
        case 'mean_norm', Fs=mean(abs(F),1);
        case 'max'
            [~,im]=max(abs(F),[],1);
            Fs=F(sub2ind(size(F),im,1:size(F,2)));
        case 'power', Fs=sqrt(mean(F.^2,1));
        case {'pca','fastpca'}
            Fc=F-mean(F,2); [u,~,~]=svd(Fc,'econ');
            if isempty(u), Fs=mean(F,1); else, Fs=u(:,1)'*Fc; end
        otherwise, Fs=mean(F,1);
    end
    Sc_timeseries(sc,:)=Fs;
end
end
