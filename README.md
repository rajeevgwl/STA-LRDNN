This repository includes the source code of the STA-LRDNN

### Files Description (References, https://github.com/abdulkarimgizzini/)
- Main.m: The main simulation file, where the simulation parameters (Channel model, OFDM parameters, Modulation scheme, etc...) are defined. 
- Channel_functions.m: Includes the pre-defined vehicular channel models [3] for different mobility conditions. (Reference: 
- Initial_Channel_Estimation.m: Includes the implementation of the data-pilot aided (DPA) channel estimation. Please note that DPA is the initial estimation step in the following conventional channel estimators.
- DNN_Datasets_Generation.m: Complex to real values conversions of the generated datasets for the studied channel estimation scheme. 
- DNN_Results_Processing.m: Processing the testing results genertead by the DNN_Testing file and caculate the BER and NMSE results of the DNN-based estimators.
- NEW_NET_TRAIN.m: The DNN training is performed employing the generated training datasets.
- TESTING.m: The DNN testing is performed employing the generated testing datasets.
- AFter above steps, the DNN results are included in a .mat files.
- Then By running the DNN_Results_Processing.m file, NMSE and BER results are produced.
