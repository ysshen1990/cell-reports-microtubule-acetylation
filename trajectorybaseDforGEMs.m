 
tra=long_mtra20;

k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

msd_all=zeros(5,length(lk));

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    x=transpose([1:5]);x=x*m;
    y=msd_single(selected_tra,5);
     %msd_all(:,i)=y*0.123*0.123;
    msd_all(:,i)=y*0.107*0.107;
    
end

D_all=zeros(size(msd_all,2),1);

Rsq=D_all;

for n=1:length(D_all)

[para rsquare]=fit_passiveMSD(x,msd_all(:,n),0);
D_all(n)=para(1);
Rsq(n)=rsquare;
end

D_all1=D_all(Rsq>0.6);
mean(D_all)
mean(D_all1)
hist(D_all1,50)
