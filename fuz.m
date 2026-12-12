%data = readtable('C:\Users\sathi\OneDrive\Desktop\laptop_backup\PycharmProjects\Fuzzy\heartKag.csv');  % Load CSV

% trying to make git conflict

% extra

clc; clear; close all;

%% 1. Load Dataset
data = readtable('C:\Users\sathi\OneDrive\Desktop\laptop_backup\PycharmProjects\Fuzzy\heartKag.csv');

%% 2. Create Mamdani FIS
fis = mamfis('Name','HeartDiseaseRisk');

inputNames = {'Age','rp','Sex','CP','BP','Cholesterol','FBS','EKG','MaxHR','Exang','Stdep','SlopeST','vesselsfluro','Thallium'};
inputRanges = [29 77; 0 1; 0 4; 94 200; 126 564; 0 1; 0 2; 71 202; 0 1; 0 6.2; 0 2; 0 3; 3 7];

% --- Age (29–77)
fis = addInput(fis,[29 77],'Name','Age');
fis = addMF(fis,'Age','trimf',[29 29 40],'Name','Young');
fis = addMF(fis,'Age','trimf',[35 50 65],'Name','Middle');
fis = addMF(fis,'Age','trimf',[55 77 77],'Name','Old');

% --- Sex (0=Female, 1=Male)
fis = addInput(fis,[0 1],'Name','Sex');
fis = addMF(fis,'Sex','trapmf',[-0.1 0 0 0.1],'Name','Female');
fis = addMF(fis,'Sex','trapmf',[0.9 1 1 1.1],'Name','Male');

% --- Chest Pain Type (0–4)
fis = addInput(fis,[0 4],'Name','CP');
fis = addMF(fis,'CP','trapmf',[-0.1 0 0 0.5],'Name','TypicalAngina');
fis = addMF(fis,'CP','trapmf',[0.5 1 1 1.5],'Name','AtypicalAngina');
fis = addMF(fis,'CP','trapmf',[1.5 2 2 2.5],'Name','NonAnginalPain');
fis = addMF(fis,'CP','trapmf',[2.5 3 4 4],'Name','Asymptomatic');

% --- Blood Pressure (94–200)
fis = addInput(fis,[94 200],'Name','BP');
fis = addMF(fis,'BP','trimf',[94 94 120],'Name','Low');
fis = addMF(fis,'BP','trimf',[110 140 170],'Name','Normal');
fis = addMF(fis,'BP','trimf',[160 200 200],'Name','High');

% --- Cholesterol (126–564)
fis = addInput(fis,[126 564],'Name','Cholesterol');
fis = addMF(fis,'Cholesterol','trimf',[126 126 200],'Name','Low');
fis = addMF(fis,'Cholesterol','trimf',[180 250 350],'Name','Medium');
fis = addMF(fis,'Cholesterol','trimf',[300 564 564],'Name','High');

% --- FBS (0/1)
fis = addInput(fis,[0 1],'Name','FBS');
fis = addMF(fis,'FBS','trapmf',[-0.1 0 0 0.1],'Name','Below120');
fis = addMF(fis,'FBS','trapmf',[0.9 1 1 1.1],'Name','Above120');

% --- EKG Results (0–2)
fis = addInput(fis,[0 2],'Name','EKG');
fis = addMF(fis,'EKG','trapmf',[-0.1 0 0 0.5],'Name','Normal');
fis = addMF(fis,'EKG','trapmf',[0.5 1 1 1.5],'Name','Abnormal');
fis = addMF(fis,'EKG','trapmf',[1.5 2 2 2.5],'Name','Hypertrophy');

% --- Max Heart Rate (71–202)
fis = addInput(fis,[71 202],'Name','MaxHR');
fis = addMF(fis,'MaxHR','trimf',[71 71 100],'Name','Low');
fis = addMF(fis,'MaxHR','trimf',[90 140 170],'Name','Medium');
fis = addMF(fis,'MaxHR','trimf',[160 202 202],'Name','High');

% --- Exercise Angina (0/1)
fis = addInput(fis,[0 1],'Name','Exang');
fis = addMF(fis,'Exang','trapmf',[-0.1 0 0 0.1],'Name','No');
fis = addMF(fis,'Exang','trapmf',[0.9 1 1 1.1],'Name','Yes');

% --- ST Depression (0–6.2)
fis = addInput(fis,[0 6.2],'Name','Stdep');
fis = addMF(fis,'Stdep','trimf',[0 0 2],'Name','Low');
fis = addMF(fis,'Stdep','trimf',[1 3 5],'Name','Medium');
fis = addMF(fis,'Stdep','trimf',[4 6.2 6.2],'Name','High');

% --- Slope of ST (0–2)
fis = addInput(fis,[0 2],'Name','SlopeST');
fis = addMF(fis,'SlopeST','trapmf',[-0.1 0 0 0.5],'Name','Upsloping');
fis = addMF(fis,'SlopeST','trapmf',[0.5 1 1 1.5],'Name','Flat');
fis = addMF(fis,'SlopeST','trapmf',[1.5 2 2 2.5],'Name','Downsloping');

% --- Number of vessels fluro (0–3)
fis = addInput(fis,[0 3],'Name','vesselsfluro');
fis = addMF(fis,'vesselsfluro','trapmf',[-0.1 0 0 0.5],'Name','Zero');
fis = addMF(fis,'vesselsfluro','trapmf',[0.5 1 1 1.5],'Name','One');
fis = addMF(fis,'vesselsfluro','trapmf',[1.5 2 2 2.5],'Name','Two');
fis = addMF(fis,'vesselsfluro','trapmf',[2.5 3 3 3],'Name','Three');

% --- Thallium (3,6,7)
fis = addInput(fis,[3 7],'Name','Thallium');
fis = addMF(fis,'Thallium','trapmf',[3 3 3.5 4],'Name','Normal');
fis = addMF(fis,'Thallium','trapmf',[5.5 6 6 6.5],'Name','FixedDefect');
fis = addMF(fis,'Thallium','trapmf',[6.5 7 7 7],'Name','ReversibleDefect');


fis = addOutput(fis,[0 1],'Name','Risk');
fis = addMF(fis,'Risk','trimf',[0 0 0.5],'Name','Low');
fis = addMF(fis,'Risk','trimf',[0.25 0.5 0.75],'Name','Medium');
fis = addMF(fis,'Risk','trimf',[0.5 1 1],'Name','High');

%% 3. Correct Rule List (16 elements each)
ruleList = [
    3 0 0 0 3 0 0 0 0 0 0 0 0 3 1 1;
    1 0 0 0 1 0 0 3 0 0 0 0 0 1 1 1;
    2 0 0 2 2 0 0 2 0 0 0 0 0 2 1 1
];

fis = addRule(fis, ruleList);

%% 4. Evaluate Fuzzy Risk for All Patients
numPatients = height(data);
riskScores = zeros(numPatients,1);



for i = 1:numPatients
    inputValues = [data.Age(i), data.Sex(i), data.CP(i), data.BP(i), data.Cholesterol(i), data.FBS(i), data.EKG(i), data.MaxHR(i), data.Exang(i), data.Stdep(i), data.SlopeST(i), data.vesselsfluro(i), data.Thallium(i)];
    riskScores(i) = evalfis(fis,inputValues);
end

data.FuzzyRisk = riskScores;

%% 5. Display & Save
disp(head(data));
writetable(data,'heart_fuzzy_risk.csv');

