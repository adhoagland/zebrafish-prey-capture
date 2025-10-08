% Index 1 in column 3 = LS
% Index 2 in column 3 = CTL
% Index 3 in column 3 = paramecia
date=('1804020');

% Index data in groups: 1=lesion, 2=ctl, 3=nofish
Idx_LS=data(:,2)==1;
Idx_CTL= data(:,2)==2;
Idx_NOFISH= data(:,2)==3;

% split table in LS, CTL and paramecia groups
LS=data(Idx_LS,3:5);
CTL=data(Idx_CTL,3:5);
NOFISH=data(Idx_NOFISH,3:5);

% plot raw numbers
figure;
X=([0 20 40]);
plot(X,LS,'c','LineWidth',2);
hold on;
plot(X,CTL,'b','LineWidth',2);
hold on;
plot(X,NOFISH,'g','LineWidth',2);
xlabel('time [min]', 'Fontsize',18);
ylabel('# of paramecia', 'Fontsize',18);
legend('lesion', 'control', 'paramecia only');
legend boxoff ;
box off;

% list parameters
n_lesion=sum(Idx_LS)
n_ctl=sum(Idx_CTL)
n_nofish=sum(Idx_NOFISH)
mean_ctl=mean(CTL)
mean_ls=mean(LS)
mean_nofish=mean(NOFISH)


% parameters
average_ctl=mean(CTL(:,3));
average_lesion=mean(LS(:,3));
average_nofish=mean(NOFISH(:,3));
stderr_ctl=std(CTL(:,3)/length(CTL));
stderr_ls=std(LS(:,3)/length(LS));
stderr_nofish=std(NOFISH(:,3)/length(NOFISH));

average=([average_ctl average_lesion average_nofish]);
stderror=([stderr_ctl stderr_ls stderr_nofish]);

figure;
hold on
bar(1, average_ctl,0.7, 'b');
hold on;
bar(2, average_lesion, 0.7, 'c');
hold on;
bar(3, average_nofish, 0.7, 'g');
hold on;
errorbar(1:3,average,stderror, '.')
ylabel('# of paramecia at start');
legend('cotrol', 'lesion', 'no fish');
legend boxoff;
box off;

%stats
[h,p]=ttest2(CTL ,LS)

% 
% % distribution raw counts
% figure; histogram(LS(:,3), 'faceColor','c', 'FaceAlpha', 0.4)
% hold on;
% histogram(CTL(:,3),'faceColor', 'b','FaceAlpha' ,0.4);
% hold on;
% histogram(NOFISH(:,3), 'faceColor','g','FaceAlpha' ,0.4)
% hold on;
% legend ('ctl', 'ls', 'no fish', 'FontSize',18);
% legend boxoff;
% xlabel('# of paramecia','FontSize',18);
% ylabel('count','FontSize',18);
% box off;


% transform to percentage
data100=[];
for row = 1:size(data,1)
    data1=data(row,3:5)./data(row,3)*100
    data100=[data100 ; data1]
end;
data100=[data(:,2) data100];

% form arrays for indexed values
ctl=data100(Idx_CTL,:,2:end);
ls=data100(Idx_LS,:,2:end);
nofish=data100(Idx_NOFISH,:,2:end);

%plot mean difference
diff=(mean(ctl) - mean(ls));
diff=diff(:,2:end);
b=X(:,1:2);
figure; plot (b,diff, 'm', 'LineWidth',2);
xlabel('time', 'FontSize' ,18);
ylabel('percent mean difference','FontSize', 18);
box off;

%plot percentage
figure;
X=([0 20 40]);
plot(X, ctl,'b','LineWidth',2);
hold on;
plot(X, ls,'c','LineWidth',2);
hold on;
plot(X, nofish,'g','LineWidth',2);
hold on;
xlabel('time [min]', 'Fontsize',18);
ylabel('% of paramecia', 'Fontsize',18);
legend('ctl', 'ls', 'no fish');
legend boxoff 
ylim([0 150]);
box off

% calculate averages
errBarctl=std(ctl)/sqrt(length(data100));
mean_ctl=mean(ctl);
errBarpar=std(ls)/sqrt(length(data100));
mean_par=mean(ls);
errBarnofish=std(nofish)/sqrt(length(data100));
mean_nofish=mean(nofish);

%plot average percentage
figure; 
lineProps.col = {'b'};
mseb(X,mean_ctl,errBarctl,lineProps,1);
hold on;
lineProps.col = {'c'};
mseb(X,mean_par,errBarpar,lineProps,1);
hold on;
lineProps.col = {'g'};
mseb(X,mean_nofish,errBarnofish,lineProps,1);
xlabel('time [min]', 'Fontsize',18);
ylabel('% of paramecia', 'Fontsize',18);
legend('ctl', 'ls', 'no fish');
legend boxoff;
ylim([40 120]);


x = 1:100; y = randn(1,100,30)*10;

%stats
[h,p]=ttest2(ctl ,ls)

min_parm_index=data(:,3)>10;
data_excl=data100(min_parm_index,:);

ctl=data_excl(Idx_CTL,:,2:end);
ls=data_excl(Idx_LS,:,2:end);
nofish=data_excl(Idx_NOFISH,:,2:end);
%plot average percentage
figure; 
lineProps.col = {'b'};
mseb(X,mean_ctl,errBarctl,lineProps,1);
hold on;
lineProps.col = {'c'};
mseb(X,mean_par,errBarpar,lineProps,1);
hold on;
lineProps.col = {'g'};
mseb(X,mean_nofish,errBarnofish,lineProps,1);
xlabel('time [min]', 'Fontsize',18);
ylabel('% of paramecia', 'Fontsize',18);
legend('ctl', 'ls', 'no fish');
legend boxoff;
ylim([40 120]);



%plot mean difference

% % distribution of consumption
% figure; histogram(ctl,'faceColor','b', 'FaceAlpha', 0.4)
% hold on;
% histogram(ls,'faceColor', 'c','FaceAlpha' ,0.4);
% hold on;
% 
% histogram(nofish, 'faceColor','g','FaceAlpha' ,0.4)
% hold on;
% legend ('ctl', 'ls', 'no fish');
% legend boxoff;
% xlabel('% of paramecia');
% ylabel('count');
% box off;

% find differences
% diff_ctl=[];
% for row=1:length(ctl);
%     diff_ctl_row=[];
%     for column=2:size(ctl,2);
%     diff_ctl1=ctl(row,column-1)-ctl(row,column);
%     diff_ctl_row=[diff_ctl_row diff_ctl1];
%     end
%     diff_ctl = [diff_ctl; diff_ctl_row];
% end
% diff_ls=[];
% for row=1:length(ls);
%     diff_ls_row=[];
%     for column=2:size(ls,2);
%     diff_ls1=ls(row,column-1)-ls(row,column);
%     diff_ls_row=[diff_ls_row diff_ls1];
%     end
%     diff_ls = [diff_ls; diff_ls_row];
% end
% diff_nofish=[];
% for row = 1:size(nofish,1);
%     diff_nofish_row=[];
%     for column=2:size(nofish,2);
%     diff_nofish1=nofish(row,column-1)-nofish(row,column);
%     diff_nofish_row=[diff_nofish_row diff_nofish1];
%     end
%     diff_nofish = [diff_nofish; diff_nofish_row];
% end
% 
% figure;
% histogram(diff_ctl, 'faceColor','b', 'FaceAlpha' , 0.4)
% hold on;
% histogram(diff_ls,'faceColor', 'c','FaceAlpha' ,0.4);
% hold on;
% histogram(diff_nofish, 'faceColor','g', 'FaceAlpha' ,0.4)
% hold on;
% legend ('ctl', 'ls', 'no fish');
% legend boxoff;  
% xlabel('diff in % paramecia between timepoints', 'FontSize', 18);
% ylabel('count', 'FontSize', 18);
% box off

%swimming
Spre=data(:,9)./10;
Spost=data(:,10)./10;
SpreLS=Spre(Idx_LS);
SpreCTL=Spre(Idx_CTL);
SpostLS=Spost(Idx_LS);
SpostCTL=Spost(Idx_CTL);


figure;hold on
subplot(1,2,1);hold on;
canonicalScatterPlot_distances(SpreCTL,SpreLS);
ylim([0 45]);
%ylabel('# paramecia eaten /min', 'Fontsize', 18);
ylabel('distance/minute [mm]', 'Fontsize', 18);
hold on;
%plot(D);
%xlabel('CTL',[],'LS',[]);
subplot(1,2,2);hold on;
canonicalScatterPlot_distances(SpostCTL,SpostLS);
ylabel('distance/minute [mm]', 'Fontsize', 18);
ylim([0 45]);
%xlabel('CTL',[],'LS',[]);



hold on;
%plot

diffCTL=abs(SpreCTL-SpostCTL);
diffLS=abs(SpreLS-SpostLS);
figure;
canonicalScatterPlot_2columns(CTL,LS);
ylabel(' diff distance/minute [mm]', 'Fontsize', 18);
hold on;
p=permuteTestDiff(CTL, LS)


% save
 save ( 'lesion', date, '.mat', 'data', 'data100');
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
