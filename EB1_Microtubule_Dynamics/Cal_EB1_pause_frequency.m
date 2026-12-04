% Cal EB1 comets pausing frequency trajectory based
% linear_tra_com=[linear_tra;disord_tra];
% long_mtra_10=get_long_mtra(linear_tra_com,10);

%tra=long_mtra20;

tra=linear_tra_all_c;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra



Pause_tra=zeros(numtra,1);


for i=1:length(dk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    Angle=cal_angle(selected_tra,1);
    Angle1=real(Angle);
    
    Angle2=Angle1(Angle1<0 & Angle1>-45);
    Angle3=Angle1(Angle1<-315 & Angle1>-360);
    Angle_forward=[Angle2;Angle3];
    
    Pause_tra(i,1)=1-length(Angle_forward)/length(Angle1);
    
 
 
    end
