% Load Train Data
load Train
XTrain
X = XTrain{1}(1,:);
YTrain = cellfun(@categorical, YTrain, 'UniformOutput', false);
classes = categories(YTrain{1});

figure
for j = 1:numel(classes)
    label = classes(j);
    idx = find(YTrain{1} == label);
    hold on
    plot(idx,X(idx))
end
hold off

xlabel("Time Step")
ylabel("Acceleration")
title("Training Sequence 1, Feature 1")
legend(classes,'Location','northwest')
% Define The LSTM Architecture
numFeatures =18;
numHiddenUnits = 300;
numClasses = 3;
layers = [ ...
    sequenceInputLayer(numFeatures)
    lstmLayer(numHiddenUnits,'OutputMode','sequence')
    bilstmLayer(numHiddenUnits,'OutputMode','sequence')
    fullyConnectedLayer(numClasses)
    softmaxLayer
    classificationLayer];
%Specify Training Options
options = trainingOptions('adam', ...
    'MaxEpochs',100, ...
    'GradientThreshold',2, ...
    'Verbose',0, ...
    'Plots','training-progress');
%Training the LSTM Network
net = trainNetwork(XTrain,YTrain,layers,options);
%Testing the LSTM Network
load Test
figure
plot(XTest{1}')
xlabel("Time Step")
legend("Feature " + (1:numFeatures))
title("Test Data")

%Classifying the Data
YPred = classify(net,XTest{1});

% Fixing type mismatch error during comparison,YPred and YTest{1} must be of the same data type (categorical).
if ~iscategorical(YPred) 
    YPred = categorical(YPred);
end

if ~iscategorical(YTest{1})
    YTest{1} = categorical(YTest{1});
end

% Calculate test accuracy
acc = sum(YPred == YTest{1}) / numel(YTest{1});
disp("Test Accuracy: " + acc*100 + "%")

%Comparing the predictions with the test data
figure
plot(YPred,'.-')
hold on
plot(YTest{1})
hold off

xlabel("Time Step")
ylabel("Activity")
title("Predicted Activities")
legend(["Predicted" "Test Data"])
%Confusion Chart
confusionchart(YTest{1}, YPred)