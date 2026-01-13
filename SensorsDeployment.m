function [Sensor,Sink] = SensorsDeployment(Eo,NumberOfNodes,AdvancedNodesPercentage,Alpha,SuperNodesPercentage,Beta,Sink,radius)
XMax=100;
YMax=100;

figure(1)
for i=1:1:NumberOfNodes
    Sensor(i).X=rand(1,1)*XMax;
    %XR(i)=Sensor(i).X;
    Sensor(i).Y=rand(1,1)*YMax;
    %YR(i)=Sensor(i).Y;
    Sensor(i).G=0;
    Sensor(i).flagdead=0;
    %initially there are no cluster heads only nodes
    Sensor(i).Type='N';
    temp_rnd0=i;
    
    distance_sink=sqrt( (Sensor(i).X-Sink.X  )^2 + (Sensor(i).Y-Sink.Y )^2 );
    
    %Random Election of Normal Nodes
    if (distance_sink<=radius)&&(temp_rnd0>=(SuperNodesPercentage+AdvancedNodesPercentage)*NumberOfNodes+1) 
        Sensor(i).Energy=Eo;
        Sensor(i).EnergyType=2;
        plot(Sensor(i).X,Sensor(i).Y,'green o');
        hold on;
    end
    if (distance_sink>radius)&&(temp_rnd0>=(SuperNodesPercentage+AdvancedNodesPercentage)*NumberOfNodes+1) 
        Sensor(i).Energy=Eo;
        Sensor(i).EnergyType=0;
        plot(Sensor(i).X,Sensor(i).Y,'ok');
        hold on;
    end
    
    %hold on;
    figure(1)
    %Random Election of Advanced Nodes
    if (distance_sink<=radius)&&((temp_rnd0>SuperNodesPercentage*NumberOfNodes)&&(temp_rnd0<(SuperNodesPercentage+AdvancedNodesPercentage)*NumberOfNodes+1))  
        Sensor(i).Energy=Eo*(1+Alpha);
        Sensor(i).EnergyType=2.5;
        plot(Sensor(i).X,Sensor(i).Y,'green +');
        hold on;
    end
    if (distance_sink>radius)&&((temp_rnd0>SuperNodesPercentage*NumberOfNodes)&&(temp_rnd0<(SuperNodesPercentage+AdvancedNodesPercentage)*NumberOfNodes+1))  
        Sensor(i).Energy=Eo*(1+Alpha);
        Sensor(i).EnergyType=0.5;
        plot(Sensor(i).X,Sensor(i).Y,'+k');
        hold on;
    end
    %legend(o,+, 'Normal Node','Advanced Node')
        %hold on;
    figure(1)
    %Random Election of Super Advanced Nodes
    
    if (distance_sink<=radius)&&(temp_rnd0<SuperNodesPercentage*NumberOfNodes+1) 
        Sensor(i).Energy=Eo*(1+Beta);
        Sensor(i).EnergyType=3;
        plot(Sensor(i).X,Sensor(i).Y,'green *');
        hold on;
    end
    
    if (distance_sink>radius)&&(temp_rnd0<SuperNodesPercentage*NumberOfNodes+1) 
        Sensor(i).Energy=Eo*(1+Beta);
        Sensor(i).EnergyType=1;
        plot(Sensor(i).X,Sensor(i).Y,'*k');
        hold on;
    end
    
end
%figure(1)
plot(Sink.X,Sink.Y,'x');%Sink
hold on;

%Energybar=zeros(1,NumberOfNodes);
%for i=1:1:NumberOfNodes
    %Energybar(i)=Sensor(i).Energy;
%end
%figure(10)
%bar(Energybar);
%legend('WIFNCP');
%xlim([-10 110]);
%ylim ([0 Eo*(1+Beta)+.01]);
%ylabel('Energy (J)');
%xlabel('Node Number');
%title('Total Remaining Energy per Round');

%theta=0:pi/20:2*pi;
%  xx=Sink.X+radius*cos(theta);
%  yy=Sink.Y+radius*sin(theta);
%plot(xx,yy,'-k','linewidth',1.5)
        
