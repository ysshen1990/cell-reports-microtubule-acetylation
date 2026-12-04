
% cal revised EB1 instant velocity, remove pausing and jump states;

 Angle=cal_angle_rev(linear_tra_all_c,1);
Angle1=real(Angle);
Angle2=Angle1;

Angle2(Angle2<0 & Angle2>-45)=1;
Angle2(Angle2<-315 & Angle2>-360)=1;
Angle2(Angle2>-315 & Angle2<-45)=0;


[x1,y1,r1]=trapdf_simplified_rev(linear_tra_all_c,1,1000000);
r1_rev=r1.*Angle2;
r1_rev1=r1_rev(r1_rev>0);

%%% cal Pause
Angle=cal_angle_rev(linear_tra_all_c,1);
Angle1=real(Angle);
Angle2=Angle1;

Angle2(Angle2<0 & Angle2>-45)=0;
Angle2(Angle2<-315 & Angle2>-360)=0;
Angle2(Angle2>-315 & Angle2<-45)=1;


[x1,y1,r1]=trapdf_simplified_rev(linear_tra_all_c,1,1000000);
r1_rev=r1.*Angle2;
r1_rev1=r1_rev(r1_rev>0);
