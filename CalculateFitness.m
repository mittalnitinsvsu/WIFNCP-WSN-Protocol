function[Fitness]=CalculateFitness2(NumberOfNodes,Chromosome,Sensor,STATISTICS)
    %Obtaining Number of CHs
    CHcount = 0;
    for SensorCounter = 1:1:NumberOfNodes 
               
        if(Chromosome(:,SensorCounter) == 1)
            CHcount = CHcount + 1;
            TempCH(CHcount).X = Sensor(SensorCounter).X;
            TempCH(CHcount).Y = Sensor(SensorCounter).Y;
            
            TempCH(CHcount).Energy = Sensor(SensorCounter).Energy;
        end;
    end;
    
    %Obtaining J2 (Compactness)
    Compactness = 0;
    for SensorCounter = 1:1:NumberOfNodes
        if(Chromosome(:,SensorCounter) == 0)
            
            MinDistance = 100000000;
            ClusterOfMinDistance = 0;
            for TempCHCount = 1:1:CHcount
                temp = sqrt((Sensor(SensorCounter).X - TempCH(TempCHCount).X)^2 + (Sensor(SensorCounter).Y - TempCH(TempCHCount).Y)^2 );
                if (temp < MinDistance)
                MinDistance = temp;
                ClusterOfMinDistance = TempCHCount;
                end;    
            end;    
            Compactness = Compactness + MinDistance;    
        end;     
    end;
    
    %Separation error obtaining
    TempCHDistanceCounter = 1;
    if (CHcount <= 1)
        Separation = 1;
    else
        for i = 1:1:CHcount - 1
            for j = i + 1:1:CHcount
                TempCHDistance(TempCHDistanceCounter) = sqrt((TempCH(i).X - TempCH(j).X)^2 + (TempCH(i).Y - TempCH(j).Y)^2 );
                TempCHDistanceCounter = TempCHDistanceCounter + 1;
            end;
        end;
       Separation = min(TempCHDistance);
    end;
    
   
    
    EnergyOfNodes=0;
    
    EnergyRatio=1;
    for SensorCounter = 1:1:NumberOfNodes
        if(Chromosome(:,SensorCounter) == 0)
            EnergyOfNodes=EnergyOfNodes+Sensor(SensorCounter).Energy;
            
        end;
    end
    EnergyOfCHs=0;
            for TempCHCount = 1:1:CHcount
            EnergyOfCHs=EnergyOfCHs+TempCH(TempCHCount).Energy;
            end;
            
               
            EnergyRatio = EnergyOfNodes/EnergyOfCHs;    
   
    Fitness = 0.5*(Compactness / Separation) + 0.5*EnergyRatio;
