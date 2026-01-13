function [Energybar,STATISTICS, Sensor] = GetStatisticsOfWSN(Sensor, Sink, NumberOfNodes, ...
                                                   STATISTICS,StatisticCounter, ...
                                                   RoundCounter,Eo,Beta)

%Counter For Dead nodes ,dead advanced nodes, and dead normal nodes
STATISTICS(StatisticCounter).DeadNodes = 0;
STATISTICS(StatisticCounter).DeadSuperNodes = 0;
STATISTICS(StatisticCounter).DeadAdvancedNodes = 0;
STATISTICS(StatisticCounter).DeadNormalNodes = 0;

STATISTICS(StatisticCounter).DeadSuperNodesInR = 0;
STATISTICS(StatisticCounter).DeadAdvancedNodesInR = 0;
STATISTICS(StatisticCounter).DeadNormalNodesInR = 0;

%Counter For Alive nodes ,Alive advanced nodes, and Alive normal nodes
STATISTICS(StatisticCounter).AliveNodes = 0;
STATISTICS(StatisticCounter).AliveSuperNodes = 0;
STATISTICS(StatisticCounter).AliveAdvancedNodes = 0;
STATISTICS(StatisticCounter).AliveNormalNodes = 0;

STATISTICS(StatisticCounter).AliveSuperNodesInR = 0;
STATISTICS(StatisticCounter).AliveAdvancedNodesInR = 0;
STATISTICS(StatisticCounter).AliveNormalNodesInR = 0;

%Number of Cluster Heads:Normal Cluster Heads,Advanced Cluster Heads
STATISTICS(StatisticCounter).ClusterHeads = 0;
STATISTICS(StatisticCounter).NormalClusterHeads = 0;
STATISTICS(StatisticCounter).AdvancedClusterHeads = 0;
STATISTICS(StatisticCounter).SuperClusterHeads = 0;

STATISTICS(StatisticCounter).ClusterHeadsInR = 0;
STATISTICS(StatisticCounter).ClusterHeadsInF = 0;

%counter for packets transmitted to Bases Station and to Cluster Heads 
%per round
STATISTICS(StatisticCounter).PACKETS_TO_CH = 0;
STATISTICS(StatisticCounter).PACKETS_TO_BS = 0;

%Counter For Total Dissipated and Remaining Energy
STATISTICS(StatisticCounter).EnergyVariance = 0;% variation in energy of all nodes

STATISTICS(StatisticCounter).DissipationEnergy = 0;
STATISTICS(StatisticCounter).RemainingEnergy = 0;

%Energybar=zeros(1,NumberOfNodes);
figure(1)
for SensorCounter = 1:NumberOfNodes
    Energybar(SensorCounter)=Sensor(SensorCounter).Energy;
    %checking if there is a dead node
    if (Sensor(SensorCounter).Energy <= 0)
        Sensor(SensorCounter).Energy = 0;
        Sensor(SensorCounter).flagdead=1;
        STATISTICS(StatisticCounter).DeadNodes = STATISTICS(StatisticCounter).DeadNodes + 1;
        if (Sensor(SensorCounter).EnergyType == 1)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Super Nodes

            STATISTICS(StatisticCounter).DeadSuperNodes = STATISTICS(StatisticCounter).DeadSuperNodes + 1;
        end;
        if (Sensor(SensorCounter).EnergyType == 0.5)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Advanced Nodes

            STATISTICS(StatisticCounter).DeadAdvancedNodes = STATISTICS(StatisticCounter).DeadAdvancedNodes + 1;
        end;
        if (Sensor(SensorCounter).EnergyType == 0)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Normal Nodes

            STATISTICS(StatisticCounter).DeadNormalNodes = STATISTICS(StatisticCounter).DeadNormalNodes + 1;
        end;
        
        if (Sensor(SensorCounter).EnergyType == 3)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Super Nodes

            STATISTICS(StatisticCounter).DeadSuperNodesInR = STATISTICS(StatisticCounter).DeadSuperNodesInR + 1;
        end;
        if (Sensor(SensorCounter).EnergyType == 2.5)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Advanced Nodes

            STATISTICS(StatisticCounter).DeadAdvancedNodesInR = STATISTICS(StatisticCounter).DeadAdvancedNodesInR + 1;
        end;
        if (Sensor(SensorCounter).EnergyType == 2)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Normal Nodes

            STATISTICS(StatisticCounter).DeadNormalNodesInR = STATISTICS(StatisticCounter).DeadNormalNodesInR + 1;
        end;
        
        
        hold on; 
    else  % (Sensor(SensorCounter).Energy > 0)
        Sensor(SensorCounter).Type = 'N';
        if (Sensor(SensorCounter).EnergyType == 1)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '*k');%Alive Advanced Node
        end
        if (Sensor(SensorCounter).EnergyType == 0.5)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '+k');%Alive Advanced Node
        end
        if (Sensor(SensorCounter).EnergyType == 0)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, 'ok');%Alive Normal Node
        end;
        
        if (Sensor(SensorCounter).EnergyType == 3)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, 'green *');%Alive Advanced Node
        end
        if (Sensor(SensorCounter).EnergyType == 2.5)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, 'green +');%Alive Advanced Node
        end
        if (Sensor(SensorCounter).EnergyType == 2)
            plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, 'green o');%Alive Normal Node
        end;
        
        hold on; 
    end;
    
end;

for SensorCounter = 1:NumberOfNodes
        %checking if there is a Alive node
    if (Sensor(SensorCounter).Energy > 0)
        STATISTICS(StatisticCounter).AliveNodes = STATISTICS(StatisticCounter).AliveNodes + 1;
        if (Sensor(SensorCounter).EnergyType == 1)
            %plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Super Nodes

            STATISTICS(StatisticCounter).AliveSuperNodes = STATISTICS(StatisticCounter).AliveSuperNodes + 1;
        end;
        if (Sensor(SensorCounter).EnergyType == 0.5)
            %plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Advanced Nodes

            STATISTICS(StatisticCounter).AliveAdvancedNodes = STATISTICS(StatisticCounter).AliveAdvancedNodes + 1;
        end;
        if (Sensor(SensorCounter).EnergyType == 0)
            %plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Normal Nodes

            STATISTICS(StatisticCounter).AliveNormalNodes = STATISTICS(StatisticCounter).AliveNormalNodes + 1;
        end;
        
        if (Sensor(SensorCounter).EnergyType == 3)
            %plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Super Nodes

            STATISTICS(StatisticCounter).AliveSuperNodesInR = STATISTICS(StatisticCounter).AliveSuperNodesInR + 1;
        end;
        if (Sensor(SensorCounter).EnergyType == 2.5)
            %plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Advanced Nodes

            STATISTICS(StatisticCounter).AliveAdvancedNodesInR = STATISTICS(StatisticCounter).AliveAdvancedNodesInR + 1;
        end;
        if (Sensor(SensorCounter).EnergyType == 2)
            %plot (Sensor(SensorCounter).X, Sensor(SensorCounter).Y, '.r');%Dead Normal Nodes

            STATISTICS(StatisticCounter).AliveNormalNodesInR = STATISTICS(StatisticCounter).AliveNormalNodesInR + 1;
        end;
    end
end



 %plot(Sink.X,Sink.Y,'x');%Sink
 hold on;
 
 STATISTICS(StatisticCounter).EnergyVariance = var(Energybar);
 STATISTICS(StatisticCounter).EnergySum = sum(Energybar);
 energyAvg = sum(Energybar)/(NumberOfNodes-STATISTICS(StatisticCounter).DeadNodes)
 STATISTICS(StatisticCounter).EnergyAvg= energyAvg;
 
figure(10)
hold off;
bar(Energybar);
legend('WIFNCP');
xlim([-10 110]);
ylim ([0 Eo*(1+Beta)+.01]);
ylabel('Energy (J)');
xlabel('Node Number');
title('Total Remaining Energy per Round');