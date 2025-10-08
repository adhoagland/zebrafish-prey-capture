
% Analyze paramecia talbe
% Index 1 flakes
% Index 2 paramecia
% Index 3 no fish
% 
% clear all;
% filename=('january_paramecia_flakes_data');
% data=[];
% save('january_paramecia_flakes.mat','data')


%  clear all;
%  close all;
% split table in LS, CTL and paramecia groups
Idx_flakes=data(:,1)==2;
Idx_paramecia= data(:,1)==1;
Idx_nofish= data(:,1)==3;

Flakes=data(Idx_flakes,2:5);
Paramecia=data(Idx_paramecia,2:5);
Nofish=data(Idx_nofish,2:5);

data100=[];
for row = 1:length(data)
    data1=data(row,2:5)./data(row,2)*100
    data100=[data100 ; data1]
end

flakes=data100(Idx_flakes,1:end);
paramecia=data100(Idx_paramecia,1:end);
nofish=data100(Idx_nofish,1:end);


%plot raw numbers
figure;
X=([0 10 20 30]);
plot(X, Flakes','r','LineWidth',2);
hold on;
plot(X, Paramecia','b','LineWidth',2);
hold on;
plot(X, Nofish','g','LineWidth',2);
xlabel('time [min]', 'Fontsize',18);
ylabel('# of paramecia', 'Fontsize',18);
legend('flakes', 'paramecia', 'no fish',18);
legend boxoff 
box off;

%plot percentage
figure;
X=([0 10 20 30]);
Xt = X';
plot(X, flakes','r','LineWidth',2);
hold on;
plot(X, paramecia','b','LineWidth',2);
hold on;
plot(X, nofish','g','LineWidth',2);
xlabel('time [min]', 'Fontsize',18);
ylabel('% of paramecia', 'Fontsize',18);
legend('flakes', 'paramecia', 'no fish');
legend boxoff 
ylim ([0 120]);
box off;

% calculate averages
errBarflakes=std(flakes)/sqrt(length(flakes));
mean_flakes=mean(flakes);
errBarpar=std(paramecia)/sqrt(length(paramecia));
mean_par=mean(paramecia);
errBarnofish=std(nofish)/sqrt(length(nofish));
mean_nofish=mean(nofish);

%plot averages
figure; 
lineProps.col = {'r'};
mseb(X,mean_flakes,errBarflakes,lineProps,1);
hold on;
lineProps.col = {'b'};
mseb(X,mean_par,errBarpar,lineProps,1);
hold on;
lineProps.col = {'g'};
mseb(X,mean_nofish,errBarnofish,lineProps,1);
xlabel('time [min]', 'Fontsize',18);
ylabel('% of paramecia', 'Fontsize',18);
legend('flakes', 'paramecia', 'no fish');
legend boxoff;
box off;
ylim([0 120]);
x = 1:100; y = randn(1,100,30)*10;

% parameters
average_flakes=mean(Flakes(:,2));
average_paramecia=mean(Paramecia(:,2));
average_nofish=mean(Nofish(:,2));
stderr_flakes=std(Flakes(:,2)/length(Flakes));
stderr_paramecia=std(Paramecia(:,2)/length(Paramecia));
stderr_nofish=std(Nofish(:,2)/length(Nofish));

average=([average_flakes average_paramecia average_nofish]);
stderror=([stderr_flakes stderr_paramecia stderr_nofish]);
[h,p]=ttest2(Flakes(:,2) ,Paramecia(:,2))
[h,p]=ttest2(flakes,paramecia)
n_flakes=sum(Idx_flakes)
n_param=sum(Idx_paramecia)
n_nofish=sum(Idx_nofish)

figure;
hold on
bar(1, average_flakes,0.7, 'r');
hold on;
bar(2, average_paramecia, 0.7, 'b');
hold on;
bar(3, average_nofish, 0.7, 'g');
hold on;
errorbar(1:3,average,stderror, '.')
ylabel('# of paramecia at start');
legend('flakes', 'paramecia', 'no fish');
legend boxoff;
box off;

%stats
[h,p]=ttest2(flakes ,paramecia)
[p,h] = ranksum(flakes(:,2),paramecia(:,2));

% plot scatter distribution
scatter_par_flakes(paramecia,flakes, nofish);

%plot mean difference
diff=(mean(flakes) - mean(paramecia));
figure; plot (X,diff, 'm', 'LineWidth',2);
xlabel('time','FontSize', 18);
ylabel('mean percent difference', 'FontSize', 18);
box off;

% plot swimming
Idx_Y1=data(:,1)==1;% paramecia
Idx_Y2=data(:,1)==2;% flakes
Y1=data(Idx_Y1,6);
Y2=data(Idx_Y2,6);


figure;
canonicalScatterPlot_2columns(Y1,Y2);