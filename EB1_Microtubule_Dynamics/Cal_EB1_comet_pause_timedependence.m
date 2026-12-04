% Cal EB1 comets pausing time dependence

tracing=long_mtra_20;
k=long_mtra_20(:,4);
 
dk=find([1;diff(k)]);  %position of new trajectory
lk=[diff(dk);size(k,1)-dk(end)+1]; %every trajectory's length
numtra=length(dk);     %number of tra

dr3_t=zeros(numtra,4);
 
for i=1:length(lk)
    selected_tra=tracing(dk(i):dk(i)+lk(i)-1,:);
    
    
    
    
    m=fix(length(selected_tra(:,1))/4);
    if length(selected_tra(:,1))<20
    dr3_t(i,:)=0;
    
    else 
        tra1=selected_tra(1:m,:);
        tra2=selected_tra(m+1:2*m+1,:);
        tra3=selected_tra(2*m+1:3*m+1,:);
        tra4=selected_tra(3*m:end,:);
      
    Angle=cal_angle(tra1,1);
    Angle1=real(Angle);
    Angle1(Angle1<=0 & Angle1>=-45)=1;
    Angle1(Angle1<=-315 & Angle1>=-360)=1;
    Angle1(Angle1>-315 & Angle1<-45)=0;
    
    dr3_t(i,1)=mean(Angle1);
    
    Angle=cal_angle(tra2,1);
    Angle1=real(Angle);
    Angle1(Angle1<=0 & Angle1>=-45)=1;
    Angle1(Angle1<=-315 & Angle1>=-360)=1;
    Angle1(Angle1>-315 & Angle1<-45)=0;
    
    dr3_t(i,2)=mean(Angle1);
    
     Angle=cal_angle(tra3,1);
    Angle1=real(Angle);
    Angle1(Angle1<=0 & Angle1>=-45)=1;
    Angle1(Angle1<=-315 & Angle1>=-360)=1;
    Angle1(Angle1>-315 & Angle1<-45)=0;
    
    dr3_t(i,3)=mean(Angle1);
    
    Angle=cal_angle(tra4,1);
    Angle1=real(Angle);
    Angle1(Angle1<=0 & Angle1>=-45)=1;
    Angle1(Angle1<=-315 & Angle1>=-360)=1;
    Angle1(Angle1>-315 & Angle1<-45)=0;
    
    dr3_t(i,4)=mean(Angle1);
    
    
 
    
   
    end
    
   
end

dr3_t1=dr3_t(dr3_t(:,1)>=0 & dr3_t(:,2)>=0 & dr3_t(:,3)>=0 & dr3_t(:,4)>=0, :);
