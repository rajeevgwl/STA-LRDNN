clc;
    mobility          =    'HIGH';
    channel_model     =    'VTV_EX';
    modulation_order  =   '16QAM';
    scheme            =    'STA';
    testing_snr       =    0:5:35; 

 SNR_index = 0:5:35;

t=1
    for j = SNR_index 
        
 %% load the testing dataset from the file 
t=t+1
file= sprintf('./%s_%s_%s_%s_DNN_testing_dataset_%g.mat', mobility, channel_model, modulation_order, scheme, j);
training_data = load(file);


%% access the input and out put training datas 

Dataset = training_data.DNN_Datasets;
X = Dataset.Test_X;
Y = Dataset.Test_Y;
%% 
        fprintf('Loaded Dataset_X: %d x %d\n', size(X, 1), size(X, 2));
        fprintf('Loaded Dataset_Y: %d x %d\n', size(Y, 1), size(Y, 2));

  
%% normalize the data 
   
% Standardize X
mu_X = mean(X);
sigma_X = std(X);
XTest = (X - mu_X) ./ sigma_X;

size (XTest);
% Standardize Y
mu_Y = mean(Y);
sigma_Y = std(Y);
YTest= (Y - mu_Y) ./ sigma_Y;


idx = randperm(size(XTrain, 1));
numTrain = floor(0.8 * numel(idx)); % 80% for training
XTraining = XTrain(idx(1:numTrain), :);
YTraining = YTrain(idx(1:numTrain), :);
XValidation = XTrain(idx(numTrain+1:end), :);
YValidation = YTrain(idx(numTrain+1:end), :);
% size(XTest)
% size(YTest)
% class(YTrain)
% class(XTrain)
% XTest = reshape(XTest, [], 1);
% YTest = reshape(YTest, [], 1);
% size(YTest)
% size(YTest)
% testMSE = loss(Mdl,XTest,YTest)
%%   to test the network using minibactchpredict
testPredictions = predict(Mdl,XTest);

plot(YTest,testPredictions,".")
hold on
plot(YTest,YTest)
hold off
xlabel("True")
ylabel("Predicted")

% Calculate accuracy
% accuracy = sum(round(testPredictions) == YTest) / numel(YTest)
% threshold = 0.5;
% binaryPredictions = testPredictions >= threshold;
% accuracy = sum(binaryPredictions == YTest) / numel(YTest);

% % Plot accuracy curve
% figure;
% plot(YTest, testPredictions, '.');
% hold on;
% plot(YTest,YTest)
% hold off
% xlabel('Actual Values');
% ylabel('Predicted Values');
% title('Scatter plot of Actual vs. Predicted Values');
% plot([min(YTest), max(YTest)], [min(YTest), max(YTest)], 'k--'); % Plot diagonal line
% legend('Data Points', 'Identity Line', 'Location', 'northwest');
% hold off;

% Display accuracy
% fprintf('Accuracy: %.2f%%\n', accuracy * 100);

% testPredictions = reshape (testPredictions,[],104);
% XTest = reshape(XTest, [], 104);
% YTest = reshape(YTest, [], 104);
%% inverse transform the scaled data 
% 
Prediction_Y = bsxfun(@plus, bsxfun(@times,testPredictions, sigma_Y), mu_Y);
       % Inverse transform the scaled input data
Original_Testing_X = bsxfun(@plus, bsxfun(@times, XTest, sigma_X), mu_X);

% Inverse transform the scaled target data
Original_Testing_Y = bsxfun(@plus, bsxfun(@times, YTest, sigma_Y), mu_Y);


%% save the files
% dest_name = sprintf('./%s_%s_%s_%s_DNN_Results_%d.mat', mobility, channel_model, modulation_order, scheme, j);
result_path = sprintf('./%s_%s_%s_%s_DNN_Results_%d.mat', mobility, channel_model, modulation_order, scheme, j);
dest_name = sprintf('./%s_%s_%s_%s_DNN_Results_%d.mat', mobility, channel_model, modulation_order, scheme, j);

% Save variables to a MAT file
save(result_path, 'Original_Testing_X', 'Original_Testing_Y','Prediction_Y');

% Load variables from the MAT file
loaded_data = load(result_path);

% Access the loaded variables
Original_Testing_X = loaded_data.Original_Testing_X;
Original_Testing_Y = loaded_data.Original_Testing_Y;
Corrected_Y = loaded_data.Prediction_Y;

% Create a structure for saving variables to another MAT file
data_to_save = struct(...
    sprintf('%s_DNN_test_x_%d', scheme, j), Original_Testing_X, ...
    sprintf('%s_DNN_test_y_%d', scheme, j), Original_Testing_Y, ...
    sprintf('%s_DNN_corrected_y_%d', scheme, j), Corrected_Y ...
    );

% Save variables to another MAT file
save(dest_name, '-struct', 'data_to_save');

    end
    