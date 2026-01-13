function [bestnest,fmin,bb]=RGN(Lb,Ub,Dim,Fun,N_iter,n)
% (Lb,Ub,Dim,Fun,Iterations,PopSize);
global initial_flag
% n=20;
a1=0.95;
a2=0.05;
%pa=a2+((a1-a2).*exp(-(t/(N_iter/10))));
% nd=30;
Lb=Lb*ones(1,Dim);
Ub=Ub*ones(1,Dim);
% disp('Version 2.0 CS');
for i=1:n,
    nest(i,:)=Lb+(Ub-Lb).*rand(size(Lb));
end
iter=1;
fitness=10^10*ones(n,1);
[fmin,bestnest,nest,fitness]=get_best_nest(nest,nest,fitness,Fun);
% N_iter=500;
for t=1:N_iter

    %%% -----------Adapt I-----------RPO---------------%
    I =rand();
    %%% -----------Adapt R---------------RPO------------%
    R = rand();
    %%% -----------Adapt Lambda --------------NMRA-----------%
    alpha_min=rand;%0.25;
    alpha_max=rand;%0.8;
    k=rand;
    lambda=alpha_max+(((alpha_max-alpha_min)*k)/500);
    %--------------Adapt pa ----------------CS-GWO--------%

    pa=a2+((a1-a2).*exp(-(t/(N_iter/10))));

    if t>N_iter/2
        new_nest=get_cuckoos(nest,bestnest,Lb,Ub); %CS-GWO
        [fnew,best,nest,fitness]=get_best_nest(nest,new_nest,fitness,Fun);
        new_nest=empty_nests(best,nest,Lb,Ub,pa, R, I) ; % RPO
        [fnew,best,nest,fitness]=get_best_nest(nest,new_nest,fitness,Fun);
        if fnew<fmin,
            fmin=fnew;
            bestnest=best;
        end
    else
        new_nest=get_different_cuckoos(nest,bestnest,Lb,Ub);
        [fnew,best,nest,fitness]=get_best_nest(nest,new_nest,fitness,Fun);
        new_nest=new_empty_nests(nest,Lb,Ub,pa, lambda); % NMRA
        [fnew,best,nest,fitness]=get_best_nest(nest,new_nest,fitness,Fun);
        if fnew<fmin,
            fmin=fnew;
            bestnest=best;
        end
    end
    bb(iter)=fmin;
    iter=iter+1;
    initial_flag=1;
end
%% --------------- All subfunctions are list below ------------------
%% Find the current best nest
function [fmin,best,nest,fitness]=get_best_nest(nest,newnest,fitness,Fun)
% Evaluating all new solutions
for j=1:size(nest,1),
    fnew=Fun(newnest(j,:));
    if fnew<=fitness(j),
        fitness(j)=fnew;
        nest(j,:)=newnest(j,:);
    end
end
% Find the current best
[fmin,K]=min(fitness);
best=nest(K,:);
function nest=get_cuckoos(nest,best,Lb,Ub)
n=size(nest,1);
beta=1;
sigma=(gamma(1+beta)*sin(pi*beta/2)/(gamma((1+beta)/2)*beta*2^((beta-1)/2)))^(1/beta);
maxiter=500;
for j=1:n/2,
    a=2-j*((2)/maxiter); % a decreases linearly fron 2 to 0
    s=nest(j,:);
    u=randn(size(s))*sigma;
    v=randn(size(s));
    step=u./abs(v).^(1/beta);
    stepsize=0.01*step.*(s-best);
    s=s+stepsize.*randn(size(s));
end
%---------------------------------------------------------------
% ----- Grey Wolf Optimization ----- %%%
%---------------------------------------------------------------
for j=((n/2)+1):n
    r1=rand(); % r1 is a random number in [0,1]
    r2=rand(); % r2 is a random number in [0,1]
    A1=2*a*r1-a; % Equation (3.3)
    C1=2*r2;% Equation (3.4)
    D_alpha=abs(C1*best-nest(j,:)); % Equation (3.5)-part 1
    X1=best-A1*D_alpha;% Equation (3.6)-part 1
    r1=rand();
    r2=rand();
    A2=2*a*r1-a; % Equation (3.3)
    C2=2*r2; % Equation (3.4)
    D_beta=abs(C2*best-nest(j,:)); % Equation (3.5)-part 2
    X2=best-A2*D_beta; % Equation (3.6)-part 2
    r1=rand();
    r2=rand();
    A3=2*a*r1-a; % Equation (3.3)
    C3=2*r2; % Equation (3.4)
    D_delta=abs(C3*best-nest(j,:)); % Equation (3.5)-part 3
    X3=best-A3*D_delta; % Equation (3.5)-part 3
    nest(j,:)=(X1+X2+X3)/3;% Equation (3.7)        %     pause
    s=nest(j,:);
end
for j=1:n
    % Apply simple bounds/limits
    s=nest(j,:);
    nest(j,:)=simplebounds(s,Lb,Ub);
end

%% Replace some nests by constructing new solutions/nests
function new_nest=empty_nests(best,nest,Lb,Ub,pa, R, I)
n=size(nest,1);
%--------------------------------------------------------------
% ----- Red Panda Optimization ----- %%%
%---------------------------------------------------------------
for i=1:n
    K=rand(size(nest))>pa;
    stepsize= R *(nest(randperm(n),:))- I * (nest(randperm(n),:));
    new_nest=nest+stepsize.*K;
end
for j=1:size(new_nest,1)
    s=new_nest(j,:);
    new_nest(j,:)=simplebounds(s,Lb,Ub);
end

function new_nest=new_empty_nests(nest,Lb,Ub,pa,lambda) %NMRA
n=size(nest,1);
K=rand(size(nest))>pa;
stepsize=lambda*(nest(randperm(n),:)-nest(randperm(n),:));
new_nest=nest+stepsize.*K;
for j=1:size(new_nest,1)
    s=new_nest(j,:);
    new_nest(j,:)=simplebounds(s,Lb,Ub);
end
function nest=get_different_cuckoos(nest,best,Lb,Ub)
n=size(nest,1);
beta=3/2;
sigma=(gamma(1+beta)*sin(pi*beta/2)/(gamma((1+beta)/2)*beta*2^((beta-1)/2)))^(1/beta);
for j=1:n,
    s=nest(j,:);
    u=randn(size(s))*sigma;
    v=randn(size(s));
    step=u./abs(v).^(1/beta);
    stepsize=0.01*step.*(s-best);
    s=s+stepsize.*randn(size(s));
    nest(j,:)=simplebounds(s,Lb,Ub);
end
% Application of simple constraints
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

%% You can replace the following by your own functions
% A d-dimensional objective function
% function z=rosenbrock(x)
% D= 30;
% sum1 = 0;
%         for i = 1:1:D
%             sum1 = sum1 + i*x(i)^4;
%         end
%         z = sum1 + rand();