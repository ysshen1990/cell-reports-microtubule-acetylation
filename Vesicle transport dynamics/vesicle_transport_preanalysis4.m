[linear_tra1_s,disord_tra1_s]=separate_lineartra(linear_tra1,3,7); %% This function determins linear_tra1 velocity
long_mtra=get_long_mtra(linear_tra1_s,20);

%[linear_tra1_s,disord_tra1_s]=separate_lineartra(linear_tra1,3,7); %% This function determins linear_tra1 velocity
%long_imtra=get_long_mtra(disord_tra1_s,20);


tra=long_mtra;

k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

msd_all=zeros(20,length(lk));

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    x=transpose([1:20]);x=x*0.1;
    y=msd_single(selected_tra,20);
    % msd_all(:,i)=y*0.133*0.133;
    msd_all(:,i)=y*0.107*0.107;
    
end

v_all=zeros(size(msd_all,2),1);
Rsq=v_all;

for n=1:length(v_all)

[para rsquare]=fit_fullactveMSD(x,msd_all(:,n),0);
v_all(n)=para(1);
Rsq(n)=rsquare;
end

v_all=v_all(Rsq>0.6);
mean(v_all)
length(v_all)
