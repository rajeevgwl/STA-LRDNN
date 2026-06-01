% DNN model design for deep learning channel estimation in vehicular
% communicatioon by EKRAM AHMED,2024
%% WELCOME

%% 

clc;


%%  enter the parameters 
 
    mobility          =    'HIGH';
    channel_model     =    'VTV_EX';
    modulation_order  =    '16QAM';
    scheme            =    'STA';
    training_snr      =     35;
    testing_snr       =     0:5:35; 
    dnn_input         =     104;
    dnn_output        =     104;
    batch_size        =      128;



%% load the training dataset from the file 
file= sprintf('./%s_%s_%s_%s_DNN_training_dataset_%g.mat', mobility, channel_model, modulation_order, scheme, training_snr);
training_data = load(file);


%% access the input and out put training datas

Dataset = training_data.DNN_Datasets;
X = Dataset.Train_X;
Y = Dataset.Train_Y;
%% ???
  fprintf('Loaded Dataset_X: %d x %d\n', size(X, 1), size(X, 2));
  fprintf('Loaded Dataset_Y: %d x %d\n', size(Y, 1), size(Y, 2));

%% normalize the data 
   
% Standardize X
mu_X = mean(X);
sigma_X = std(X);
XTrain = (X - mu_X) ./ sigma_X;

% Standardize Y
mu_Y = mean(Y);
sigma_Y = std(Y);
YTrain = (Y - mu_Y) ./ sigma_Y;

%% VALIDATION AND TRAINING DATA 
idx = randperm(size(XTrain, 1));
numTrain = floor(0.8 * numel(idx)); % 80% for training
XTraining = XTrain(idx(1:numTrain), :);
YTraining = YTrain(idx(1:numTrain), :);
XValidation = XTrain(idx(numTrain+1:end), :);
YValidation = YTrain(idx(numTrain+1:end), :);

%% trained the layer

% layers = [
%     featureInputLayer(104, 'Name', 'featureinput')
%     fullyConnectedLayer(30, 'Name', 'fc')
%     batchNormalizationLayer('Name', 'batchnorm_1') % Add batch normalization layer
%     leakyReluLayer( 0.01,'Name', 'leakyrelu_1')
%     reluLayer('name','reluLayer_1')
%     fullyConnectedLayer(30, 'Name', 'fc_1')
%     leakyReluLayer(0.01, 'Name', 'leakyrelu_2')
%     reluLayer('name','reluLayer_1')
%     dropoutLayer(0.001, 'Name', 'dropout_2')
%     fullyConnectedLayer(30, 'Name', 'fc_2')
%     reluLayer('name','reluLayer_1')
%     batchNormalizationLayer('Name', 'batchnorm_2') % Add another batch normalization layer
%     leakyReluLayer(0.01, 'Name', 'leakyrelu_3')
%     fullyConnectedLayer(104, 'Name', 'fc_3')
%     regressionLayer('Name', 'regressionoutput')];


layers = [
    featureInputLayer(104,"Name","featureinput")
    fullyConnectedLayer(30,"Name","fc")
    leakyReluLayer(0.06,"Name","leakeyrelu_1")
    fullyConnectedLayer(30,"Name","fc_1")
    leakyReluLayer(0.06,"Name","leakeyrelu_2")
    fullyConnectedLayer(30,"Name","fc_12")
    leakyReluLayer(0.06,"Name","leakyrelu_3")
    fullyConnectedLayer(104,"Name","fc_3")
    regressionLayer("Name","regressionoutput")];

% Define the options for training
options = trainingOptions('adam', ...
    'MaxEpochs', 500, ...
    'MiniBatchSize', 128, ...
    'Plots', 'training-progress', ...
    'ValidationData', {XValidation, YValidation}, ...
    'ValidationFrequency', 500, ...
    'LearnRateSchedule', 'none', ...
    'shuffle', 'every-epoch', ...
    'LearnRateDropFactor',1, ...
    'Verbose', true, ...
    'VerboseFrequency', 100, ...
    'ValidationPatience', batch_size); 

% Train the network
Mdl = trainNetwork(XTraining  , YTraining, layers, options);

