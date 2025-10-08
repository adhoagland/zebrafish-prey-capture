
% Analyze paramecia talbe
% Index 1 in column 3 = LS
% Index 2 in column 3 = CTL
% Index 3 in column 3 = paramecia

% filename=('180228_LS.xlsx')
% sheet =2;
% [num,txt,raw] = xlsread(filename, sheet)


% eliminate NaN
% Index=(NaN==0);
% data=data(Index)=[];
data100=[];
% transform to percentage
for row = 1:length(data)
    data1=data(row,2:end)./data(row,2)*100
    data100=[data100 ; data1]
end

% split table in LS, CTL and paramecia groups
Idx_LS=data(:,1)==1;
Idx_CTL= data(:,1)==2;
Idx_P= data(:,1)==3;

% form arrays for indexed values
LS100=data100(Idx_LS,:);
CTL100=data100(Idx_CTL,:);
P100=data100(Idx_P,:);

LS=data(Idx_LS,2:end);
CTL=data(Idx_CTL,2:end);
P=data(Idx_P,2:end);
% LS=LS(:,3:end);
% % make values in to percentage
% LS100=[];
% for row = 1:length(LS)
%     LS1=LS(row,:)./LS(row,1)*100;
%     LS100=[LS100; LS1];
% end
% 
% Idx_CTL=data(:,2)==2;
% CTL=data(Idx_CTL,:);
% CTL=CTL(:,3:end);
% CTL100=[];
% for row = 1:length(CTL)
%     CTL1=CTL(row,:)./CTL(row,1)*100;
%     CTL100=[CTL100; CTL1];
% end
% Idx_P=data(:,2)==3;
% P=data(Idx_P,:);
% P=P(:,3:end);
% P100=[];
% for row = 1:length(P)
%    P1=P(row,:)./P(row,1)*100;
%     P100=[P100; P1];
% end


%plots
%plot raw numbers
figure;
X=([0 10 20 30 40 50]);
plot(X,LS,'r','LineWidth',2);
hold on;
plot(X,CTL,'g','LineWidth',2);
hold on;
plot(X,P,'m','LineWidth',2);
xlabel('time [min]', 'Fontsize',18);
ylabel('# of paramecia', 'Fontsize',18);
legend('lesion', 'control', 'paramecia only');
legend boxoff ;

%plot percentage
figure;
X=([0 10 20 30 40 50]);
plot(X,LS100,'r','LineWidth',2);
hold on;
plot(X,CTL100,'g','LineWidth',2);
hold on;
plot(X,P100,'m','LineWidth',2);
xlabel('time [min]', 'Fontsize',18);
ylabel('% of paramecia', 'Fontsize',18);
legend('lesion', 'control', 'paramecia only');
legend boxoff 

% calculate averages
errBarLS100=std(LS100)/sqrt(length(data));
mean_LS100=mean(LS100);
errBarCTL100=std(CTL100)/sqrt(length(data));
mean_CTL100=mean(CTL100);
errBarP100=std(P100)/sqrt(length(data));
mean_P100=mean(P100);

%polot
figure; 
lineProps.col = {'r'};
mseb(X,mean_LS100,errBarLS100,lineProps,1);
hold on;
lineProps.col = {'b'};
mseb(X,mean_CTL100,errBarCTL100,lineProps,1);
hold on;
lineProps.col = {'m'};
mseb(X,mean_P100,errBarP100,lineProps,1);
xlabel('time [min]', 'Fontsize',18);
ylabel('% of paramecia', 'Fontsize',18);
legend('lesion', 'control', 'paramecia only');
legend boxoff;


x = 1:100; y = randn(1,100,30)*10;

%stats
[h,p]=ttest2(CTL100,LS100)
% t = (1:100) - 50; y(2,:,:) = repmat(t,[1,1,30]);
% y(2,:,:) = y(2,:,:) + 0.06.*y(2,:,:).^2 + randn(1,100,30)*10;
% y(3,:,:) = repmat(t,[1,1,30]);
% y(3,:,:) = 60 - abs(y(3,:,:))+ randn(1,100,30)*10;
% y_mean = mean(y,3); y_std = std(y,[],3);
% figure; title('Default renderer'),
% mseb(x,y_mean,y_std);ylim([-50 150])
% legend('Line 1','Line 2','Line 3')
% figure; title('openGL');
% mseb(x,y_mean,y_std,[],1);ylim([-50 150]) 
% legend('Line 1','Line 2','Line 3')
