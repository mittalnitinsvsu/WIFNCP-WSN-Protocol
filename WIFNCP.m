%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    Energy efficient clustering protocol in wireless sensor networks  %
%    using an adaptive hybrid optimization algorithm                   %  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%clc;
%1. STEP ONE INITIALIZE PARAMETERS %%%%%%%%%%%%%%%%%
%Field Dimensions - X and Y maximum (in meters)
YMax = 100;
XMax = 100;
Sink.X = 50;
Sink.Y = 50;
%Number of Nodes in the field
NumberOfNodes = 100;
%Optimal Election Probability of a node to become cluster head
OptimalElectionProbability =0.05;% Percentage of nodes than are CH

%radius
radius=30;
s=1;
%threshold parameters
sv=0;
ht=100;
st=2;
%temprature range
tempi=50;
tempf=200;
%maximum number of rounds
RoundMax = input('Input Number of Rounds   ');
% 2. Initialize WSN to be heterogeneous:                                      %
%Values for Hetereogeneity
%Percentage of nodes than are advance
AdvancedNodesPercentage = 0.2;
% alpha
Alpha = 1;

%Percentage of nodes than are advance
SuperNodesPercentage = 0.1;
% beta
Beta = 2;

% 3. Initialize Radio Energy Dissipation Model (Radio communication model):   %
%Energy Model (all values in Joules)
Eo = 1;%Initial Energy 1J
ETX = 50 * 0.000000001;
ERX = 50 * 0.000000001;%Eelec=Etx=Erx
Efs = 10 * 0.000000000001;
Emp = 0.0013 * 0.000000000001;%Transmit Amplifier types
EDA = 5 * 0.000000001;%Data Aggregation Energy
do = sqrt(Efs / Emp);%Computation of do % short distance
%%%%%%%%%%%%%%%%%% END OF INITIALIZE PARAMETERS %%%%%%%%%%%%%%%%%%%%%%%%
TotalEnergy=(1-AdvancedNodesPercentage-SuperNodesPercentage)*NumberOfNodes*Eo + AdvancedNodesPercentage*NumberOfNodes*(1+Alpha)*Eo + SuperNodesPercentage*NumberOfNodes*(1+Beta)*Eo
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%   STEP TWO      %%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%     Creation of the random Sensor Network     %%%%%%%%%%%%%%%
% i.e. Deployment of sensors (normal, advanced, super & sink) in the field
[Sensor,Sink] = SensorsDeployment(Eo,NumberOfNodes,AdvancedNodesPercentage,Alpha,SuperNodesPercentage,Beta,Sink,radius);
%%%%%%%%%%%%%%%%   END OF SENSORS DEPLOYEMENT  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%   STEP Three      %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%    Initilize Optimization Algorithm Parameters     %%%%%%%%%%%%%%%%%

%First Iteration
STATISTICS = [];
AliveNodeSTATISTICS = [];
C = [];
X = [];
Y = [];

first_dead = -1;
ten_dead = -1;
twenty_dead = -1;
thirty_dead = -1;
forty_dead = -1;
half_dead = -1;
sixty_dead = -1;
seventy_dead = -1;
eighty_dead = -1;
ninty_dead = -1;
Last_dead = -1;

flag_first_dead = 0;
flag_ten_dead = 0;
flag_twenty_dead = 0;
flag_thirty_dead = 0;
flag_forty_dead = 0;
flag_half_dead = 0;
flag_sixty_dead = 0;
flag_seventy_dead = 0;
flag_eighty_dead = 0;
flag_ninty_dead = 0;
flag_last_dead = 0;

flag_half_energy = 0;
flag_twentyfive_energy = 0;
flag_seventyfive_energy = 0;

StatisticCounter = 1;
RoundCounter = 0;
NetworkAlive = true;

%%%%%%%%%%%%%%%%%%%%%%%    STEP FOUR    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%    Rounds of Optimization Algorithm   %%%%%%%%%%%%

while((RoundCounter <= RoundMax && NetworkAlive))
    
    RoundCounter
    figure(1);
    %hold off;
    cv = tempi + (tempf-tempi).*rand(1,1);  %%%%%%Current sensing value C(v)
    [Energybar,STATISTICS, Sensor] = GetStatisticsOfWSN(Sensor, Sink, NumberOfNodes, ...
                                              STATISTICS,StatisticCounter, ...
                                              RoundCounter,Eo,Beta);
                                          
                                        
    %STATISTICS(StatisticCounter).DeadNodes
    
    %When the first node dies
    if (STATISTICS(StatisticCounter).DeadNodes >= 1)
        if(flag_first_dead == 0)
            first_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_first_dead = 1;
        end;
    end;
    
    if (STATISTICS(StatisticCounter).DeadNodes >= 10)
        if(flag_ten_dead == 0)
            ten_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_ten_dead = 1;
        end;
    end;
    
    if (STATISTICS(StatisticCounter).DeadNodes >= 20)
        if(flag_twenty_dead == 0)
            twenty_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_twenty_dead = 1;
        end;
    end;
    
    if (STATISTICS(StatisticCounter).DeadNodes >= 30)
        if(flag_thirty_dead == 0)
            thirty_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_thirty_dead = 1;
        end;
    end;
    
    if (STATISTICS(StatisticCounter).DeadNodes >= 40)
        if(flag_forty_dead == 0)
            forty_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_forty_dead = 1;
        end;
    end;
    
    %When the half nodes die
    if (STATISTICS(StatisticCounter).DeadNodes >= (NumberOfNodes/2))
        if(flag_half_dead == 0)
            half_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_half_dead = 1;
        end;
    end;
    
    if (STATISTICS(StatisticCounter).DeadNodes >= 60)
        if(flag_sixty_dead == 0)
            sixty_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_sixty_dead = 1;
        end;
    end;
    
    if (STATISTICS(StatisticCounter).DeadNodes >= 70)
        if(flag_seventy_dead == 0)
            seventy_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_seventy_dead = 1;
        end;
    end;
    
    if (STATISTICS(StatisticCounter).DeadNodes >= 80)
        if(flag_eighty_dead == 0)
            eighty_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_eighty_dead = 1;
        end;
    end;
    
    if (STATISTICS(StatisticCounter).DeadNodes >= 90)
        if(flag_ninty_dead == 0)
            ninty_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_ninty_dead = 1;
        end;
    end;
     %When the last node dies
    if (STATISTICS(StatisticCounter).DeadNodes >= (NumberOfNodes-3))
        if(flag_last_dead == 0)
            Last_dead = StatisticCounter; %  first_dead: the round where the first node died                   
            flag_last_dead = 1;
        end;
    end;
    if (STATISTICS(StatisticCounter).DeadNodes >= (NumberOfNodes-2))
        break;
    end;
    
        if(STATISTICS(StatisticCounter).DeadNodes > 0)
            if(STATISTICS(StatisticCounter).DeadNodes == NumberOfNodes-1)
                  %Last_dead = StatisticCounter; %  Last_dead: the round where the Last node died                   
                  NetworkAlive = false; %If all Nodes Died
            end;
        end;
        
    IsCluster = 0;  
    
    %Cluster-Head Election Phase
    [Sensor, STATISTICS,IsCluster,C, X, Y] = ClusterHeadElection(Sensor, Sink, ...
                                                        STATISTICS,StatisticCounter,IsCluster, ...
                                                        C, X, Y,sv,cv,ht,st,...
                                                        NumberOfNodes, ...
                                                        OptimalElectionProbability, ...
                                                        ETX, ERX, Efs, Emp, EDA, do);
                                                    
    
    %Election of Associated Cluster Head for Normal Nodes %i.e. Connection
    %Establishment and Data Transmission phases (steady state phase)
     if(IsCluster == 1)
        [Sensor, STATISTICS] = ClusterHeadAssociation(Sensor,STATISTICS, ...
                                                  StatisticCounter, ...
                                                  NumberOfNodes,sv,cv,ht,st, ...
                                                  ETX, ERX, Efs, Emp, EDA, do, ...
                                                  C);
         for SensorCounter = 1:NumberOfNodes
             %Calculation of Total Remaining Energy
             STATISTICS(StatisticCounter).RemainingEnergy = STATISTICS(StatisticCounter).RemainingEnergy + Sensor(SensorCounter).Energy;
         end;
    
    end;
    
    hold on;
    sv=cv;
    inisv=sv;
    if (cv >= 180)
      sv=inisv;
    end 
    %DrawVoronoiCell(X,Y, XMax, YMax);
    
    
    
    %TotalEnergy*0.5
    
if STATISTICS(StatisticCounter).EnergySum<=(TotalEnergy*0.75)
    if(flag_seventyfive_energy == 0)
                       
            flag_seventyfive_energy = 1;
    
        
        
    %flag_twentyfive_energy = 0;
figure(11)
%hold off;
subplot (3,1,1);
bar(Energybar);
legend('WIFNCP');
xlim([-10 110]);
ylim ([0 Eo*(1+Beta)+.01]);
ylabel('Energy (J)');
xlabel('Node Number');
title('Nodes Remaining Energy when total energy reduces to 75%');
end;
end

if STATISTICS(StatisticCounter).EnergySum <=(TotalEnergy*0.5)
        if(flag_half_energy == 0)
                       
            flag_half_energy = 1;
        
        

figure(11)
%hold off;
subplot (3,1,2);
bar(Energybar);
legend('WIFNCP');
xlim([-10 110]);
ylim ([0 Eo*(1+Beta)+.01]);
ylabel('Energy (J)');
xlabel('Node Number');
title('Nodes Remaining Energy when total energy reduces to 50%');
        end
end;

if STATISTICS(StatisticCounter).EnergySum<=(TotalEnergy*0.25)
    if(flag_twentyfive_energy == 0)
                       
            flag_twentyfive_energy = 1;
     
        
        
    %flag_twentyfive_energy = 0;
figure(11)
%hold off;
subplot (3,1,3);
bar(Energybar);
legend('WIFNCP');
xlim([-10 110]);
ylim ([0 Eo*(1+Beta)+.01]);
ylabel('Energy (J)');
xlabel('Node Number');
title('Nodes Remaining Energy when total energy reduces to 25%');
end;
end
    
    if(IsCluster == 1) 
        StatisticCounter = StatisticCounter+1;
    end 
    RoundCounter = RoundCounter + 1;   
end;

first_dead
len=length(STATISTICS);
len
Last_dead
for i=1:1:StatisticCounter;
    x(i)=i;
    AliveNodeSTATISTICS(i) = NumberOfNodes - STATISTICS(i).DeadNodes;
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

figure(2)
x=1:1:StatisticCounter;
y=1:1:StatisticCounter;

for i=1:1:StatisticCounter;
    x(i)=i;
    y(i) = NumberOfNodes - STATISTICS(i).DeadNodes;
end
plot(x,y,'r','LineWidth',2);
hold on
legend('WIFNCP')
ylabel('Number of Alive Nodes')
xlabel('Number of Rounds')
title('Number of Alive Nodes per Round');

figure(3)
x=1:1:StatisticCounter;
y=1:1:StatisticCounter;

for i=1:1:StatisticCounter;
    x(i)=i;
    y(i) = (STATISTICS(i).RemainingEnergy/100)*(1/Eo);
end
plot(x,y,'r','LineWidth',2);
hold on
legend('WIFNCP')
ylabel('Average Energy')
xlabel('Number of Rounds')
title('Average Energy per Round');

figure(4)
x=1:1:StatisticCounter;
y=1:1:StatisticCounter;
packet_BS=zeros(1,StatisticCounter)
for i=1:1:StatisticCounter;
    x(i)=i;
    a(i)=STATISTICS(i).PACKETS_TO_BS;
    packet_BS2(i)=packet_BS(i)+STATISTICS(i).PACKETS_TO_BS;
    packet_BS(i+1)=packet_BS2(i);
   % y(i) = STATISTICS(i).PACKETS_TO_BS;
    y(i) = packet_BS2(i);
end
plot(x,y,'r','LineWidth',2);
hold on
legend('WIFNCP')
ylabel('PACKETS TO Basestation')
xlabel('Number of Rounds')
title('PACKETS TO Basestation per Round');

figure(5)
x=1:1:StatisticCounter;
y=1:1:StatisticCounter;

for i=1:1:StatisticCounter;
    x(i)=i;
    y(i) = STATISTICS(i).DissipationEnergy;
end
plot(x,y,'r','LineWidth',2);
hold on
legend('WIFNCP')
ylabel('Total Dissipation Energy')
xlabel('Number of Rounds')
title('Total Dissipation Energy per Round');

figure(6)
x=1:1:StatisticCounter;
y=1:1:StatisticCounter;

for i=1:1:StatisticCounter;
    x(i)=i;
    y(i) = STATISTICS(i).RemainingEnergy;
end
plot(x,y,'r','LineWidth',2);
hold on
legend('WIFNCP')
ylabel('Total Remaining Energy')
xlabel('Number of Rounds')
title('Total Remaining Energy per Round');

figure(7)
x=1:1:StatisticCounter;
y=1:1:StatisticCounter;

for i=1:1:StatisticCounter;
    x(i)=i;
    y(i) = STATISTICS(i).PACKETS_TO_CH;
end
plot(x,y,'r','LineWidth',2);
hold on
legend('WIFNCP')
ylabel('PACKETS TO Clusterheads')
xlabel('Number of Rounds')
title('PACKETS TO Clusterheads per Round');

figure(8)
x=1:1:StatisticCounter;
y=1:1:StatisticCounter;

for i=1:1:StatisticCounter;
    x(i)=i;
    y(i) = STATISTICS(i).EnergyVariance;
end
plot(x,y,'r','LineWidth',2);
hold on
legend('WIFNCP')
ylabel('Energy Variance')
xlabel('Number of Rounds')
title('Energy Variance per Round');