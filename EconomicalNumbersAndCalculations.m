clear all;
close all;
clc;
N=2*10^6;%No. of Ihnabitants
M=0.5*10^6;%No. of visitors per month
D=6;
H=34;
S=D*H;
InPerSQM=(N+M)/S;
W=5+60+25;
Fd=5;
TtFd=Fd*(N+M)/10^3;%[Tn]
WT=W*(N+M)/10^3;%[m^3]
HNight=50;%[Eur]
ocupation=0.8;
HperY=365.25*24;
NoParcels=M*ocupation;
TotalBIPA=HNight*ocupation*HperY/24*NoParcels;
TotalCost=100*10^12;
DeficitInTimesofTheProjectOnlyHotels=TotalCost*(1+0.03)^50-(TotalBIPA*50);
%The rest with data centers
BenefitDataCenter=1/(0.02);%[TB/(Eur/yr)]-->[(Eur/yr)/TB]
SurfacePerTB=0.42*10^(-4);%[m^2/TB]
SNeed=DeficitInTimesofTheProjectOnlyHotels/((BenefitDataCenter/SurfacePerTB)*50)/10^6;
SQNeed=sqrt(SNeed);
%No way to finance 500k visitors deficit per year with 50Eur/night. Data centers of 2km
%sq are needed.
pf=0.35;
PowerPerPerson=5;%[kW]
%Part of the cheese
Cheese_IL;
Cheese_GazaStrip;
