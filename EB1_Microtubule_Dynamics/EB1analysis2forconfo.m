projected_tra=long_tra_3_5(:,[1,2,5,6]);
tra=projected_tra;

k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

msd_all=zeros(5,length(lk));

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    x=transpose([1:5]);x=x*0.4;
    y=msd_single(selected_tra,5);
    % msd_all(:,i)=y*0.133*0.133;
     msd_all(:,i)=y*0.123*0.123;
   % msd_all(:,i)=y*0.185*0.185;
end

D_all=zeros(size(msd_all,2) ,1);
a_all=D_all;
Rsq=D_all;

for n=1:length(D_all)

[para rsquare]=fit_confinedMSD(x,msd_all(:,n),0);
D_all(n)=para(1);
a_all(n)=para(2);
Rsq(n)=rsquare;
end

linear_tra=select_linear_tra(projected_tra,a_all,1.5,2);
disord_tra=select_linear_tra(projected_tra,a_all,0,1.5);



%%% find linear trajectories



tra=linear_tra;

k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

msd_all=zeros(5,length(lk));

for i=1:length(lk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    x=transpose([1:5]);x=x*0.4;
    y=msd_single(selected_tra,5);
    % msd_all(:,i)=y*0.133*0.133;
     msd_all(:,i)=y*0.123*0.123;
     %msd_all(:,i)=y*0.161*0.161;
    
end

v_all=zeros(size(msd_all,2),1);
Rsq=v_all;

for n=1:length(v_all)

[para rsquare]=fit_fullactveMSD(x,msd_all(:,n),0);
v_all(n)=para(1);
Rsq(n)=rsquare;
end

x=dwelltime(linear_tra);x=x.*0.4;dwellT=mean(x);
v_all=v_all(Rsq>0.6);

mean(v_all)
dwellT
max(linear_tra(:,4))
max(projected_tra(:,4))
