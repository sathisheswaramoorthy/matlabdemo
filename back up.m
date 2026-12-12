clc; clear; close all;

%% 1. Load Dataset
data = readtable('C:\Users\sathi\OneDrive\Desktop\laptop_backup\PycharmProjects\Fuzzy\heartKag.csv', ...
                 'PreserveVariableNames', true, 'TextType', 'string');

summary(data)
head(data,10)


data = standardizeMissing(data,["","?"]);  % treat empty or "?" as NaN
disp('check');
%disp(data, 5)
data = rmmissing(data);  
disp('check1');% remove rows with any NaN
%disp(data)

% Assuming first 13 columns are features, last column is target (0/1 risk)
X = table2array(data(:,1:13));  % features
%disp('withpout target')
%disp(X);

% Original target column
targetCol = data{:,14};  
disp('targetCol');
disp(targetCol)

% Create numeric target
Y = zeros(height(data),1);
Y(targetCol == "Presence") = 1;
Y(targetCol == "Absence")  = 0;

% Display numeric target
disp('Numeric target Y:')
disp(Y)


% Now concatenate
dataArray = [X Y];
disp('dataArray')
disp(dataArray)

%% 2. Split into Training and Testing Sets (80/30)
n = size(dataArray,1);
idx = randperm(n);
trainData = dataArray(idx(1:round(0.8*n)),:);    % 70% training
testData  = dataArray(idx(round(0.8*n)+1:end),:); % 30% testing

numTrain = size(trainData,1);
numTest  = size(testData,1);

fprintf('Training samples: %d\n', numTrain);
fprintf('Testing samples:  %d\n', numTest);

%% 3. Generate Initial FIS Using Subtractive Clustering (data-driven rules)
% Radius controls granularity (smaller radius = more rules)

Xin = trainData(:,1:end-1);  % features
Xout = trainData(:,end);     % target

% Ensure numeric
Xin = double(Xin);
Xout = double(Xout);

%disp("feature, target")
%disp(Xin)
%disp(Xout)

% Make sure Xin and Xout are numeric and finite
validRows = all(isfinite(Xin),2) & isfinite(Xout);
Xin = Xin(validRows,:);
Xout = Xout(validRows,:);

% Create options object for Subtractive Clustering
opt = genfisOptions('SubtractiveClustering');

% Set radius (granularity)
opt.ClusterInfluenceRange = 0.5;   % smaller = more clusters

% Generate initial FIS
initFIS = genfis(Xin, Xout, opt);

% Display the generated FIS
disp(initFIS)

%% 4. Train ANFIS
maxEpochs = 50;
[trainedFIS, trainError, stepSize, chkFIS, chkError] = anfis(trainData, initFIS, ...
    [maxEpochs 0 0.01 0.9 1.1], [], testData);

%% 5. Evaluate on Test Data
predicted = evalfis(trainedFIS, testData(:,1:end-1));

% Binarize output (since target = 0/1)
predictedLabel = predicted > 0.5;

% Compute Accuracy
accuracy = sum(predictedLabel == testData(:,end)) / length(predictedLabel);
fprintf('ANFIS Test Accuracy: %.2f%%\n', accuracy*100);

%% 6. Save the Trained FIS
writeFIS(trainedFIS,'HeartDiseaseANFIS');

%% 7. Optional: Add Predicted Risk to Original Table
data.ANFISRisk = evalfis(trainedFIS, X);
writetable(data,'heart_ANFIS_risk.csv');

