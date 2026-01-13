function [NMRbest,fmin,bb]=NMRA_HYBRID_WSN(PopulationSize,NumberOfNodes,Sol,Sensor,OptimalElectionProbability,STATISTICS,StatisticCounter)
n=PopulationSize;                % colonny size of NMR
d=NumberOfNodes;%3;
Lb=0*ones(1,d);
Ub=1*ones(1,d);
maxiter=10;
counter=0;
bp=0.05;
breeders=n/5;        % breeder population
% workers=n-breeders;  % worker population
iter=1;

for i = 1:1:n
    for SensorCounter = 1:1:d
     if(Sensor(SensorCounter).Energy <= 0)
            NMRsolution(i,SensorCounter)=0;
        else
            %Probability For a Sensor to Be a Cluster Head
            if(rand <= OptimalElectionProbability && Sensor(SensorCounter).Energy>=STATISTICS(StatisticCounter).EnergyAvg)
               NMRsolution(i,SensorCounter)=1;
            else
               NMRsolution(i,SensorCounter)=0;
            end;
        end;
 
    end;
    NMRfitness(i)=CalculateFitness(NumberOfNodes,Sol(i,:),Sensor);
end

% Find the current NMRbest
[fmin,I]=min(NMRfitness);
NMRbest=NMRsolution(I,:);
S=NMRsolution;

while (iter<maxiter) % Loop over worker and breeders
    %For workers
    CF=(1-iter/maxiter)^(2*iter/maxiter);
    P=(0.95-0.4)*exp(1/(1+(2*iter)/maxiter));
    R=rand-0.5;
    for i=11:n,
        alpha_min=0.5;%0.25;
        alpha_max=0.9; k=rand; p=0.95;
        lambda=alpha_min+((alpha_max-alpha_min)*p^(k-1));
        % Find random NMR in the neighbourhood
        ab=randperm(n);
        L=Levy(d);
        if iter<maxiter/4
            S(i,:)=(NMRsolution(i,:)+L.*(NMRsolution(ab(1),:)-NMRsolution(ab(2),:)));
           
        elseif iter>maxiter/4 && iter<2*maxiter/4
            
            r1=rand(); % r1 is a random number in [0,1]
            r2=rand(); % r2 is a random number in [0,1]
            a=2-iter*((2)/maxiter); % a decreases linearly fron 2 to 0 
            
            % a2 linearly dicreases from -1 to -2 to calculate t 
            a2=-1+iter*((-1)/maxiter);
            b=1;               
            l=(a2-1)*rand+1;   
            WOA=2*a*r1-a;  
            COA=2*r2;      
            if r2<0.5
                if abs(WOA)>=1
                    D_X_rand=abs(COA*NMRsolution(i,:)-S(i,:)); 
                    S(i,:)=NMRsolution(i,:)-WOA*D_X_rand;      
                elseif abs(WOA)<1
                    D_Leader=abs(COA*NMRbest-S(i,:)); % Eq. (2.1)
                    S(i,:)=NMRbest-WOA*D_Leader;      % Eq. (2.2)
                end
            elseif r2>=0.5
                distance2Leader=abs(NMRbest-S(i,:));
                
                S(i,:)=distance2Leader*exp(b.*l).*cos(l.*2*pi)+NMRbest;
            end
        elseif iter>2*maxiter/4 && iter<3*maxiter/4
            
            if rand>0.5
                Sp(i,:)=L.*NMRsolution(ab(1),:)-L.*NMRsolution(ab(2),:);
                S(i,:)=NMRsolution(i,:)+P*R*Sp(i,:);
            else
                Sp(i,:)=lambda*lambda*NMRsolution(ab(1),:)-NMRsolution(ab(2),:);
                S(i,:)=NMRsolution(i,:)+P*CF*Sp(i,:);
            end
           
        else
            
            Flame_no=round(n-iter*((n-1)/maxiter));
            
            if i<=Flame_no % Update the position 
                
                distance_to_flame=abs(NMRbest-S(i,:));
                b=1;
                t=(a-1)*rand+1;
                S(i,:)=distance_to_flame*exp(b.*t).*cos(t.*2*pi)+S(i,:);
                
            end
            
            if i>Flame_no % Upaate the position 
                distance_to_flame=abs(NMRbest-S(i,:));
                b=1;
                t=(a-1)*rand+1;
                S(i,:)=distance_to_flame*exp(b.*t).*cos(t.*2*pi)+S(Flame_no,:);
                
            end
           
        end
              S(i,:)=simplebounds(S(i,:),Lb,Ub);
              S(i,:)=round(S(i,:));
        Fnew=CalculateFitness(NumberOfNodes,S(i,:),Sensor);
        % If NMRfitness improves (better NMRsolutions found), update then
        if (Fnew<=NMRfitness(i)),
            NMRsolution(i,:)=S(i,:);
            NMRfitness(i)=Fnew;
        end
    end
    %For Breeders
    for z=1:breeders;
        if rand>bp
            NMRneighbours=randperm(10);
            S(z,:)=(1-lambda).*(S(z,:))+(lambda*(NMRbest-NMRsolution(NMRneighbours(1),:)));
            S(z,:)=simplebounds(S(z,:),Lb,Ub);
            S(z,:)=round(S(z,:));
            Fnew=CalculateFitness(NumberOfNodes,S(z,:),Sensor);
            % If NMRfitness improves (better NMRsolutions found), update then
            if (Fnew<=NMRfitness(z)),
                NMRsolution(z,:)=S(z,:);
                NMRfitness(z)=Fnew;
            end
        end
    end
    if Fnew == NMRfitness,
        counter=counter+1;
    end
   
    [fmin,I]=min(NMRfitness);
    NMRbest=NMRsolution(I,:);
    S=NMRsolution;
    
    bb(iter)=fmin;
   
    iter=iter+1;
    
    if counter <=10;
        beta=1;
        sigma=(gamma(1+beta)*sin(pi*beta/2)/(gamma((1+beta)/2)*beta*2^((beta-1)/2)))^(1/beta);
        for j=1:n,
            ab=randperm(n);
            a=2-j*((2)/maxiter); % a decreases linearly fron 2 to 0
            s=S(j,:);
            u=randn(size(s))*sigma;
            v=randn(size(s));
            step=u./abs(v).^(1/beta);
            r1=rand(); % r1 is a random number in [0,1]
            r2=rand(); % r2 is a random number in [0,1]
            A1=2*a*r1-a; 
            C1=2*r2;
            D_alpha=abs(C1*NMRbest-S(j,:)); 
            X1=NMRbest-A1*D_alpha;
            r1=rand();
            r2=rand();
            A2=2*a*r1-a; 
            C2=2*r2; 
            D_beta=abs(C2*NMRbest-S(j,:)); 
            X2=NMRbest-A2*D_beta; 
            r1=rand();
            r2=rand();
            A3=2*a*r1-a; 
            C3=2*r2; 
            D_delta=abs(C3*NMRbest-S(j,:)); 
            X3=NMRbest-A3*D_delta; 
            S(j,:)=(X1+X2+X3)/3;
            S(j,:)=simplebounds(S(j,:),Lb,Ub);
            S(j,:)=round(S(j,:));
            
            Fnew=CalculateFitness(NumberOfNodes,S(j,:),Sensor);
            
            % If NMRfitness improves (better NMRsolutions found), update then
            if (Fnew<=NMRfitness(j)),
                NMRsolution(z,:)=S(z,:);
                NMRfitness(z)=Fnew;
            end
        end
       
    end
end

function L=Levy(d)
beta=3/2;
sigma=(gamma(1+beta)*sin(pi*beta/2)/(gamma((1+beta)/2)*beta*2^((beta-1)/2)))^(1/beta);
u=randn(1,d)*sigma;
v=randn(1,d);
step=u./abs(v).^(1/beta);
L=0.01*step;

function s=simplebounds(s,Lb,Ub)
  % Apply the lower bound
  ns_tmp=s;
  I=ns_tmp<Lb;
  ns_tmp(I)=Lb(I);
  
  % Apply the upper bounds 
  J=ns_tmp>Ub;
  ns_tmp(J)=Ub(J);
  % Update this new move 
  s=ns_tmp;