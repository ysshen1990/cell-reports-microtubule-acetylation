tra=long_imtra;

k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

msd_all=zeros(10,length(lk));

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    x=transpose([1:10]);x=x*0.2;
    y=msd_single(selected_tra,10);
    % msd_all(:,i)=y*0.133*0.133;
    msd_all(:,i)=y*0.107*0.107;
    
end

D_all=zeros(size(msd_all,2),1);

Rsq=D_all;

for n=1:length(D_all)

[para rsquare]=fit_passiveMSD(x,msd_all(:,n),0);
D_all(n)=para(1);
Rsq(n)=rsquare;
end
