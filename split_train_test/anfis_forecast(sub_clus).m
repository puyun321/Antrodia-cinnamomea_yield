training_input = xlsread('D:\lab\research\牛樟芝成分分析\B71\training_data.xlsx','training_input');
training_input = training_input(:,2:end);
training_output = xlsread('D:\lab\research\牛樟芝成分分析\B71\training_data.xlsx','training_output');
training_output = training_output(:,2:end);
training_data = cat(2,training_input,training_output);
testing_input = xlsread('D:\lab\research\牛樟芝成分分析\B71\training_data.xlsx','testing_input');
testing_input = testing_input(:,2:end);
testing_output = xlsread('D:\lab\research\牛樟芝成分分析\B71\training_data.xlsx','testing_output');
testing_output = testing_output(:,2:end);
testing_data = cat(2,testing_input,testing_output);

%%
opt = genfisOptions("SubtractiveClustering");
opt.ClusterInfluenceRange = 0.3;
opt.AcceptRatio = 0.9;
opt.RejectRatio = 0.8;
% opt.InputMembershipFunctionType = ["gaussmf" "gaussmf" "gaussmf" "gaussmf" "gaussmf" "gaussmf" "gaussmf"];
% opt.OutputMembershipFunctionType = ['constant']
in_fis=genfis(training_input, training_output,opt);
% in_fis=genfis2(training_input, training_output,0.7);
figure
plotmf(in_fis,'input',1)
print('-dbmp','initial_input1');
figure
plotmf(in_fis,'input',2)
print('-dbmp','initial_input2');
figure
plotmf(in_fis,'input',3)
print('-dbmp','initial_input3');
figure
plotmf(in_fis,'input',4)
print('-dbmp','initial_input4');
figure
plotmf(in_fis,'input',5)
print('-dbmp','initial_input5');
figure
plotmf(in_fis,'input',6)
print('-dbmp','initial_input6');
figure
plotmf(in_fis,'input',7)
print('-dbmp','initial_input7');

%%
% opt = anfisOptions('InitialFIS',3,'EpochNumber',200);
[out_fis,error]=anfis([training_input training_output],in_fis,200);


%%


rule=showrule(out_fis,"Format","symbolic");
ruleview(out_fis);
surfview(out_fis);

%%
figure
plotmf(out_fis,'input',1)
print('-dbmp','input1');
figure
plotmf(out_fis,'input',2)
print('-dbmp','input2');
figure
plotmf(out_fis,'input',3)
print('-dbmp','input3');
figure
plotmf(out_fis,'input',4)
print('-dbmp','input4');
figure
plotmf(out_fis,'input',5)
print('-dbmp','input5');
figure
plotmf(out_fis,'input',6)
print('-dbmp','input6');
figure
plotmf(out_fis,'input',7)
print('-dbmp','input7');

%%
train_out=evalfis(training_input,out_fis);
test_out=evalfis(testing_input,out_fis);

figure;
plot(training_output,'b-');
hold on;
plot(train_out,'r--');
title('Training')
xlabel('sample');
ylabel('Yield (g/30ml)');
print('-dbmp','訓練');

figure;
plot(testing_output,'b-');
hold on;
plot(test_out,'r--');
title('Testing')
xlabel('sample');
ylabel('Yield (g/30ml)');
print('-dbmp','測試');

%%
figure;
plotregression(training_output,train_out,'Training');
print('-dbmp','訓練R');
figure;
plotregression(testing_output,test_out,'Testing');
print('-dbmp','測試R');

%%
predict_rule=[];
for i=1:size(out_fis.Rules,2)  
    predict_rule=[predict_rule; out_fis.Rules(1,i).Antecedent];
end

%%


plot_rule=8;
% plot input membership function result
x = (0:0.001:1)';
y = evalmf(out_fis.Inputs(1,1).MembershipFunctions(1,predict_rule(plot_rule,1)),x);
figure;
subplot(9,1,1);
plot(x,y,'black','LineWidth',3)
xlabel('pH','FontSize', 12)
% ylabel('Degree of membership')

y = evalmf(out_fis.Inputs(1,2).MembershipFunctions(1,predict_rule(plot_rule,2)),x);
subplot(9,1,2);
plot(x,y,'black','LineWidth',3)
xlabel('Glucose(g/L)','FontSize', 12)
% ylabel('Degree of membership')

y = evalmf(out_fis.Inputs(1,3).MembershipFunctions(1,predict_rule(plot_rule,3)),x);
subplot(9,1,3);
plot(x,y,'black','LineWidth',3)
xlabel('PDB','FontSize', 12)
% ylabel('Degree of membership')

y = evalmf(out_fis.Inputs(1,4).MembershipFunctions(1,predict_rule(plot_rule,4)),x);
subplot(9,1,4);
plot(x,y,'black','LineWidth',3)
xlabel('Camphor Polysaccharide(g/L)','FontSize', 12)
ylabel('Degree of membership','FontSize', 12)

y = evalmf(out_fis.Inputs(1,5).MembershipFunctions(1,predict_rule(plot_rule,5)),x);
subplot(9,1,5);
plot(x,y,'black','LineWidth',3)
xlabel('Camphor(g/L)','FontSize', 12)
% ylabel('Degree of membership')

y = evalmf(out_fis.Inputs(1,6).MembershipFunctions(1,predict_rule(plot_rule,6)),x);
subplot(9,1,6);
plot(x,y,'black','LineWidth',3)
xlabel('Camphor extract(g/L)','FontSize', 12)
% ylabel('Degree of membership')

y = evalmf(out_fis.Inputs(1,7).MembershipFunctions(1,predict_rule(plot_rule,7)),x);
subplot(9,1,7);
plot(x,y,'black','LineWidth',3)
xlabel('Agar(g/L)','FontSize', 12)
% ylabel('Degree of membership')

subplot(9,1,9);
plot(x,y,'black','LineWidth',3)
xlabel('Degree of membership','FontSize', 12)
ylabel('Yield(g/30ml)','FontSize', 12)

%%
% plot output membership function result
% x = (0.0064:0.001:0.4701)';
plot_rule=1;
x = (-1:0.001:1)';
y = evalmf(out_fis.Outputs.MembershipFunctions(plot_rule),x);
max(y)

plot_rule=2;
x = (-1:0.001:1)';
y = evalmf(out_fis.Outputs.MembershipFunctions(plot_rule),x);
max(y)

plot_rule=3;
x = (-1:0.001:1)';
y = evalmf(out_fis.Outputs.MembershipFunctions(plot_rule),x);
max(y)

plot_rule=4;
x = (-1:0.001:1)';
y = evalmf(out_fis.Outputs.MembershipFunctions(plot_rule),x);
max(y)

plot_rule=5;
x = (-1:0.001:1)';
y = evalmf(out_fis.Outputs.MembershipFunctions(plot_rule),x);
max(y)

plot_rule=6;
x = (-1:0.001:1)';
y = evalmf(out_fis.Outputs.MembershipFunctions(plot_rule),x);
max(y)

x = (-1:0.001:1)';
relative_y=[];
for i=1:size(x)  
    relative_y=[relative_y; evalmf(out_fis.Outputs.MembershipFunctions(plot_rule),[-1 -1 -1 -1 -1 -1 x(i)])];
end

plot_rule=7;
x = (-1:0.001:1)';
y = evalmf(out_fis.Outputs.MembershipFunctions(plot_rule),x);
max(y)
