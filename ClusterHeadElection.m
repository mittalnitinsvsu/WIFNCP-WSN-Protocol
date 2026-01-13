function [Sensor, STATISTICS,IsCluster, C, X, Y] = ClusterHeadElection(Sensor, Sink, ...
                                                        STATISTICS,StatisticCounter,IsCluster, ...
                                                        C, X, Y,sv,cv,ht,st, ...
                                                        NumberOfNodes, ...
                                                        OptimalElectionProbability, ...
                                                        ETX, ERX, Efs, Emp, EDA, do)
PopulationSize = 20;%Population size
%MaxIteration = 10;%Maximum number of generations                                                
para=[PopulationSize 0.7];%0.8
 Sol = zeros(PopulationSize,NumberOfNodes);
 %20=n=para(1);           % Population size, typically 10 to 25
%0.8=p=para(2);           % probabibility switch
                                                    
%[best,fmin,N_iter]=fpa_demo(para,NumberOfNodes,Sol,Sensor,OptimalElectionProbability,STATISTICS,StatisticCounter) ; % for stable aware
[best,fmin,N_iter]=NMRA_HYBRID_WSN(PopulationSize,NumberOfNodes,Sol,Sensor,OptimalElectionProbability,STATISTICS,StatisticCounter);

%[best,fmin,N_iter]=efpa_demo(para,NumberOfNodes,Sol,Sensor,OptimalElectionProbability,STATISTICS,StatisticCounter) ; % for stable aware


MinFitnessIndividual=best;
MinFitness=fmin;
a=sum(MinFitnessIndividual);

%Actual Election of CHs
countCHs = 0;
countNCHs = 0;
countACHs = 0; 
countSCHs = 0;
countCHs_R = 1;
countCHs_F = 1;
figure(1);
hold off;
for SensorCounter = 1:1:NumberOfNodes
    if Sensor(SensorCounter).flagdead~=1
     if((MinFitnessIndividual(:,SensorCounter) == 1))
         countCHs = countCHs + 1;
         STATISTICS(StatisticCounter).PACKETS_TO_BS = STATISTICS(StatisticCounter).PACKETS_TO_BS + 1;
         Sensor(SensorCounter).Type = 'C';
if Sensor(SensorCounter).Type =='C' && (Sensor(SensorCounter).EnergyType==2||Sensor(SensorCounter).EnergyType==2.5||Sensor(SensorCounter).EnergyType==3)
countCHs_R=countCHs_R +1;
C(countCHs).X = Sensor(SensorCounter).X;
C(countCHs).Y = Sensor(SensorCounter).Y;
end
if Sensor(SensorCounter).Type =='C' && (Sensor(SensorCounter).EnergyType==0||Sensor(SensorCounter).EnergyType==0.5||Sensor(SensorCounter).EnergyType==1)
countCHs_F=countCHs_F +1;
C(countCHs).X = Sensor(SensorCounter).X;
C(countCHs).Y = Sensor(SensorCounter).Y;
end

%stop
%S(i).G=100;
%S(i).G=round(1/p)-1;

%plot(Sensor(SensorCounter).X,Sensor(SensorCounter).Y,'*b');
plot(C(countCHs).X,C(countCHs).Y,'*b');
%distance=sqrt( (S(i).xd-(S(n+1).xd) )^2 + (S(i).yd-(S(n+1).yd) )^2 );
distance_sink=sqrt( (Sensor(SensorCounter).X-Sink.X )^2 + (Sensor(SensorCounter).Y-Sink.Y )^2 );
%C(cluster).distance=distance;
C(countCHs).Distance=distance_sink;
% if (S(i).type=='C' && distance_sink>r)
C(countCHs).ID = SensorCounter;
X(countCHs) = Sensor(SensorCounter).X;
Y(countCHs) = Sensor(SensorCounter).Y;

min_dis_CH=sqrt( (Sensor(SensorCounter).X-Sink.X )^2 + (Sensor(SensorCounter).Y-Sink.Y )^2 );
min_dis_ClusterHD=1;
%added
if Sensor(SensorCounter).Type =='C' && (Sensor(SensorCounter).EnergyType==2||Sensor(SensorCounter).EnergyType==2.5||Sensor(SensorCounter).EnergyType==3)
%if S(i).type=='C' && (S(i).ENERGY==2)
for s=1:1:countCHs_R-1
temp_CH=min_dis_CH;
% if ( temp_CH<min_dis_CH )
% min_dis_CH=temp_CH;
% min_dis_ClusterHD=c;
% end
end
end
%stop
if Sensor(SensorCounter).Type =='C' && (Sensor(SensorCounter).EnergyType==0||Sensor(SensorCounter).EnergyType==0.5||Sensor(SensorCounter).EnergyType==1)
%if S(i).type=='C' && (S(i).ENERGY==0)
for c=1:1:countCHs_F-1
%temp_CH=min(min_dis_CH,sqrt( (C(c).X-C(s).X)^2 + (C(c).Y-C(s).Y)^2 ) );
temp_CH=min(min_dis_CH,sqrt( (C(c).X-Sink.X)^2 + (C(c).Y-Sink.Y)^2 ) );

if ( temp_CH<min_dis_CH )
min_dis_CH=temp_CH;
min_dis_ClusterHD=c;
end
end
end

STATISTICS(StatisticCounter).AliveNodesInR=STATISTICS(StatisticCounter).AliveSuperNodesInR+STATISTICS(StatisticCounter).AliveAdvancedNodesInR +STATISTICS(StatisticCounter).AliveNormalNodesInR;
%alive_r=alive_nr+alive_inr+alive_ar;
%if alive_nr==0
if STATISTICS(StatisticCounter).AliveNodesInR==0
distance=distance_sink;
end
%if alive_nr~=0;
if STATISTICS(StatisticCounter).AliveNodesInR~=0
distance= min_dis_CH;
end
C(countCHs).Distance=distance;
%cluster=cluster+1;
countCHs=countCHs+1;
 
%Calculation of Energy dissipated (CH->BS)
distance;
if (cv >= ht)
            test = cv-sv;
            if (test >= st)
if (distance>do)
Sensor(SensorCounter).Energy = Sensor(SensorCounter).Energy - ((ETX+EDA)*(4000) + Emp*4000*( distance^4));     
end
if (distance<=do)
Sensor(SensorCounter).Energy = Sensor(SensorCounter).Energy - ((ETX+EDA)*(4000) + Emp*4000*( distance^2));     
end
end
end
     end
end
end
      
STATISTICS(StatisticCounter).ClusterHeads = countCHs;


if(countCHs > 0)
    IsCluster = 1;
end;