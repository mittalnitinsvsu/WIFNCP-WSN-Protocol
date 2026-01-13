%___________________________________________________________________%
% Naked Mole Rat Algorithm(NMRA) source codes demo version 1.0      %
%            By "Rohit Salgotra" Dated: 25-08-2019                  %
%___________________________________________________________________%

function [NMRbest,fmin,bb]=NMRA_HYBRID(Ub,Lb,d,Fun,maxiter,n);
% function [NMRbest,fmin,bb]=NMRA_chebyshevmap(Fun,d,n,maxiter,Ub,Lb,func_num);
% n=50;                % colonny size of NMR
counter=0;
bp=0.05;
breeders=n/5;        % breeder population
% workers=n-breeders;  % worker population
iter=1;
% bp=2-iter*((2)/maxiter);              % breeding parameter
%  bp=(0.95-0.4)*exp(1/(1+(2*iter)/maxiter));
for i=1:n,
    %     Lb+(Ub-Lb).*rand(1,d)
    NMRsolution(i,:)=Lb+(Ub-Lb).*rand(1,d);
    NMRfitness(i)=Fun(NMRsolution(i,:));
    %     NMRfitness(i)=feval(Fun,NMRsolution(i,:)',func_num)';
end
% NMRfitness=sort(NMRfitness);
% Find the current NMRbest
[fmin,I]=min(NMRfitness);
NMRbest=NMRsolution(I,:);
S=NMRsolution;
% W=zeros(n,d);

while (iter<maxiter) % Loop over worker and breeders
    %For workers
    CF=(1-iter/maxiter)^(2*iter/maxiter);
    P=(0.95-0.4)*exp(1/(1+(2*iter)/maxiter));
    R=rand-0.5;
    for i=11:n,
        alpha_min=0.5;%0.25;
        alpha_max=0.9; k=rand; p=0.95;
        lambda=alpha_min+((alpha_max-alpha_min)*p^(k-1));
        %         lambda=2-iter*((2)/maxiter);
        % Find random NMR in the neighbourhood
        ab=randperm(n);
        L=Levy(d);
        %         if bp <0.05,
        if iter<maxiter/4
            S(i,:)=(NMRsolution(i,:)+L.*(NMRsolution(ab(1),:)-NMRsolution(ab(2),:)));
            %              S(z,:)=c (1/4)*sin(pi*S(z,:));  %Sine Map (1/4)*sin(pi*v(k,:));
            % Evaluate new NMRsolutions
            %             Equation 1
            %         elseif bp> 0.05 && bp < 0.25,
        elseif iter>maxiter/4 && iter<2*maxiter/4
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            %%%%%%%%%%----------WHALE OPTIMIZATION ALGORITHM-----%%%%%%%%%%%%%%
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            r1=rand(); % r1 is a random number in [0,1]
            r2=rand(); % r2 is a random number in [0,1]
            a=2-iter*((2)/maxiter); % a decreases linearly fron 2 to 0 in Eq. (2.3)
            
            % a2 linearly dicreases from -1 to -2 to calculate t in Eq. (3.12)
            a2=-1+iter*((-1)/maxiter);
            b=1;               %  parameters in Eq. (2.5)
            l=(a2-1)*rand+1;   %  parameters in Eq. (2.5)
            WOA=2*a*r1-a;  % Eq. (2.3) in the paper
            COA=2*r2;      % Eq. (2.4) in the paper
            if r2<0.5
                if abs(WOA)>=1
                    D_X_rand=abs(COA*NMRsolution(i,:)-S(i,:)); % Eq. (2.7)
                    S(i,:)=NMRsolution(i,:)-WOA*D_X_rand;      % Eq. (2.8)
                elseif abs(WOA)<1
                    D_Leader=abs(COA*NMRbest-S(i,:)); % Eq. (2.1)
                    S(i,:)=NMRbest-WOA*D_Leader;      % Eq. (2.2)
                end
            elseif r2>=0.5
                distance2Leader=abs(NMRbest-S(i,:));
                % Eq. (2.5)
                S(i,:)=distance2Leader*exp(b.*l).*cos(l.*2*pi)+NMRbest;
            end
        elseif iter>2*maxiter/4 && iter<3*maxiter/4
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            %%%%%%%%%%----------MARINE PREDATOR ALGORITHM-----%%%%%%%%%%%%%%
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            if rand>0.5
                Sp(i,:)=L.*NMRsolution(ab(1),:)-L.*NMRsolution(ab(2),:);
                S(i,:)=NMRsolution(i,:)+P*R*Sp(i,:);
            else
                Sp(i,:)=lambda*lambda*NMRsolution(ab(1),:)-NMRsolution(ab(2),:);
                S(i,:)=NMRsolution(i,:)+P*CF*Sp(i,:);
            end
            % stepsize(i,j)=RL(i,j)*(Elite(i,j)-RL(i,j)*S(j,:)(i,j));
            %                     S(j,:)(i,j)=S(j,:)(i,j)+P*R*stepsize(i,j);
            %Equation 3
            %         elseif bp >0.50 && bp < 0.75,
        else
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            %%%%%%%%%%----------MOTH FLAME OPTIMIZATION-----%%%%%%%%%%%%%%
            %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
            Flame_no=round(n-iter*((n-1)/maxiter));
            
            if i<=Flame_no % Update the position of the moth with respect to its corresponsing flame
                
                % D in Eq. (3.13)
                distance_to_flame=abs(NMRbest-S(i,:));
                b=1;
                t=(a-1)*rand+1;% Eq. (3.12)
                S(i,:)=distance_to_flame*exp(b.*t).*cos(t.*2*pi)+S(i,:);
                
            end
            
            if i>Flame_no % Upaate the position of the moth with respct to one flame
                
                % Eq. (3.13)
                distance_to_flame=abs(NMRbest-S(i,:));
                b=1;
                t=(a-1)*rand+1;
                
                % Eq. (3.12)
                S(i,:)=distance_to_flame*exp(b.*t).*cos(t.*2*pi)+S(Flame_no,:);
                
            end
            %                     stepsize(i,j)=RB(i,j)*(RB(i,j)*Elite(i,j)-S(j,:)(i,j));
            %                     S(j,:)(i,j)=Elite(i,j)+P*CF*stepsize(i,j);
            %Equation 4
            %else bp>0.75 && bp < 0.95;
            %   Sp(i,:)=lambda*NMRsolution(ab(1),:)-lambda*NMRsolution(ab(2),:);
            %  S(i,:)=NMRsolution(i,:)+P*R*Sp(i,:);
        end
        %vi = pop + sf(:, ones(1, problem_size)) .* (pbest - pop + pop(r1, :) - popAll(r2, :));
        %           S(i,:)=cos(iter*acos(S(i,:))); %cos(k*acos(v(k,:)));
        %         Fnew= feval(Fun,S(i,:)',func_num)';
        Fnew=Fun(S(i,:));
        % If NMRfitness improves (better NMRsolutions found), update then
        if (Fnew<=NMRfitness(i)),
            NMRsolution(i,:)=S(i,:);
            NMRfitness(i)=Fnew;
        end
    end
    %For Breeders
    for z=1:breeders;
        if rand>bp
            %                 stepsize(i,j)=RB(i,j)*(Elite(i,j)-RB(i,j)*S(j,:)(i,j));
            %                 S(j,:)(i,j)=S(j,:)(i,j)+P*R*stepsize(i,j);
            NMRneighbours=randperm(10);
            S(z,:)=(1-lambda).*(S(z,:))+(lambda*(NMRbest-NMRsolution(NMRneighbours(1),:)));
            %             Fnew= feval(Fun,S(z,:)',func_num)';
            Fnew=Fun(S(z,:));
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
    for i=1:n
        Flag4Ub=S(i,:)>Ub';
        Flag4Lb=S(i,:)<Lb';
        S(i,:)=(S(i,:).*(~(Flag4Ub+Flag4Lb)))+Ub'.*Flag4Ub+Lb'.*Flag4Lb;
    end
    %     NMRfitness=sort(NMRfitness);
    [fmin,I]=min(NMRfitness);
    NMRbest=NMRsolution(I,:);
    S=NMRsolution;
    %     S=(1/4)*sin(pi*S);
    bb(iter)=fmin;
    %     fmin=bmin;
    iter=iter+1;
    
    %     if bb(iter)
    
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
            A1=2*a*r1-a; % Equation (3.3)
            C1=2*r2;% Equation (3.4)
            D_alpha=abs(C1*NMRbest-S(j,:)); % Equation (3.5)-part 1
            X1=NMRbest-A1*D_alpha;% Equation (3.6)-part 1
            r1=rand();
            r2=rand();
            A2=2*a*r1-a; % Equation (3.3)
            C2=2*r2; % Equation (3.4)
            D_beta=abs(C2*NMRbest-S(j,:)); % Equation (3.5)-part 2
            X2=NMRbest-A2*D_beta; % Equation (3.6)-part 2
            r1=rand();
            r2=rand();
            A3=2*a*r1-a; % Equation (3.3)
            C3=2*r2; % Equation (3.4)
            D_delta=abs(C3*NMRbest-S(j,:)); % Equation (3.5)-part 3
            X3=NMRbest-A3*D_delta; % Equation (3.5)-part 3
            S(j,:)=(X1+X2+X3)/3;% Equation (3.7)
            %  s=S(j,:);
            %  stepsize=0.01*step.*(s-NMRbest);
            %  S(j,:)=s+stepsize.*randn(size(s));
            %      S(j,:)(j,:)=s;
            Fnew=Fun(S(j,:));
            %     % If NMRfitness improves (better NMRsolutions found), update then
            if (Fnew<=NMRfitness(j)),
                NMRsolution(z,:)=S(z,:);
                NMRfitness(z)=Fnew;
            end
        end
        for i=1:n
            Flag4Ub=S(i,:)>Ub';
            Flag4Lb=S(i,:)<Lb';
            S(i,:)=(S(i,:).*(~(Flag4Ub+Flag4Lb)))+Ub'.*Flag4Ub+Lb'.*Flag4Lb;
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
