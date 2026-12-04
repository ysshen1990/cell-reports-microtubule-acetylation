
%Cal EB1 comet size pause vs non pause
long_mtra_10=get_long_mtra(linear_tra,10);

tra=long_mtra_10;

%tra=linear_tra;
k=tra(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra



Shapechange_tra1=zeros(numtra,1);


for i=1:length(dk)
    selected_tra=tra(dk(i):dk(i)+lk(i)-1,:);
    Angle=cal_angle(selected_tra,1);
    % digitalize linear, pausing, linear 1, pause 0
    Angle1=real(Angle);
    Angle1(Angle1<0 & Angle1>-45)=1;
    Angle1(Angle1<-315 & Angle1>-360)=1;
    Angle1(Angle1<1 | Angle1>1)=0;
    
    % digitalize linear, pausing, linear 0, pause 1
    Angle2=real(Angle);
    Angle2(Angle2<0 & Angle2>-45)=0;
    Angle2(Angle2<-315 & Angle2>-360)=0;
    Angle2(Angle2<0 | Angle2>0)=1;
    
    %calculate mean shape in linear
    meanp1=selected_tra(2:end-1,5).*Angle1;
    meanP1=meanp1(meanp1>0);
    %calculate mean shape in pause
    
    meanp2=selected_tra(2:end-1,5).*Angle2;
    meanP2=meanp2(meanp2>0);
    
    
    % access pausing shape/linear shape
    Shapechange_tra1(i,1)=(mean(meanP2)+mean(meanP1))/2*0.123;
    
  
    end
