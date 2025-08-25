clc;clear;close all;
%% a 
% definition
constellation_fig1 = [-9, -7, -5, -3, -1, 1, 3, 5, 7, 9];

% The midpoint between adjacent constellation points is calculated as the decision boundary
decision_boundaries_fig1 = (constellation_fig1(1:end-1) + constellation_fig1(2:end)) / 2;

% Plot constellation points
figure;
hold on;
grid on;
plot(constellation_fig1, zeros(size(constellation_fig1)), 'ko', 'MarkerSize', 10, 'LineWidth', 2);
xlabel('Signal Value');
ylabel('Amplitude');
title('Decision Boundaries for Figure 1 Constellation');
axis([-10 10 -1 2]);

% Draw decision boundaries
for i = 1:length(decision_boundaries_fig1)
    plot([decision_boundaries_fig1(i), decision_boundaries_fig1(i)], [-0.5, 0.5], 'r--', 'LineWidth', 1.5);
end

legend('Constellation Points', 'Decision Boundaries');
hold off;
%% 2c. Randomly generate 10^7 numbers from the set {0,1,2,3,4,5,6,7,8,9}
N = 10^7; % totlal
digits = floor(10 * rand(1, N)); 

%% 2d. Count the number of times each decimal number appears in 10^7 experiments
counts = histcounts(digits, -0.5:9.5); % Count the frequency 
probabilities = counts / N; %Calculated frequency 

% Output
disp('The number and probability of occurrence of the number:');
for i = 0:9
    fprintf('number %d: number = %d, probability = %.6f\n', i, counts(i+1), probabilities(i+1));
end

%% 2e. Randomly generate 10^7 symbols from the constellation diagram in Figure 1
% According to Figure 1, the symbol values of the constellation chart are [-9, -7, -5, -3, -1, 1, 3, 5, 7, 9]
constellation = [-9, -7, -5, -3, -1, 1, 3, 5, 7, 9]; % Constellation symbol set
random_symbols = constellation(randi([1, 10], 1, N)); % Randomly generated symbol

%% 2f. Count the number of occurrences of each of the 10^7 symbols
symbol_counts = histcounts(random_symbols, [-9.5:2:9.5]); % Count 
symbol_probabilities = symbol_counts / N; % Calculate
% Output
disp('The number and probability of the symbol occurrence:');
for i = 1:length(symbol_counts)
    fprintf('symbol %d: number = %d, probability = %.6f\n', constellation(i), symbol_counts(i), symbol_probabilities(i));
end

%% 2g. Generate 10^7 Gaussian noise samples with zero mean
SNR = 30; 
T = 1; % time
Es = mean(constellation.^2); % Average constellation energy 
Ps = Es / T; % Average signal power
Pn = Ps / (10^(SNR / 10)); % Noise power
noise = sqrt(Pn) * randn(1, N); % Gaussian noise

%% 2h. Add noise to random symbols and perform ML detection
noisy_symbols = random_symbols + noise; % add

% ML detection
detected_symbols = constellation(knnsearch(constellation', noisy_symbols')); 

% Computation detection error
errors = sum(detected_symbols ~= random_symbols); % Error quantity
error_probability = errors / N; % Detection error probability
disp(['Symbol detection error probability: ', num2str(error_probability)]);
%% 2i. Repeat, SNR = 60
SNR = 60; 
Pn = Ps / (10^(SNR / 10)); % New noise power
noise = sqrt(Pn) * randn(1, N); % Gaussian noise generation

% ML detection
noisy_symbols = random_symbols + noise; % Add noise

% Nearest neighbor detection
detected_symbols = constellation(knnsearch(constellation', noisy_symbols'));

% Computation detection error
errors = sum(detected_symbols ~= random_symbols); % Error quantity
error_probability_snr60 = errors / N; % Detection error probability
disp(['Symbol detection error probability (SNR=60): ', num2str(error_probability_snr60)]);
%% repeating Q2-a: Draw Decision Boundaries for Maximum Likelihood (ML) Detection for Figure 2

% Define the constellation points for Figure 2
constellation_fig2 = [
    -4,  1; % a8
    -4, -1; % a9
    -2,  1; % a4
    -2, -1; % a5
     0,  1; % a0
     0, -1; % a1
     2,  1; % a2
     2, -1; % a3
     4,  1; % a6
     4, -1; % a7
];

% Plot the constellation points
figure;
hold on;
grid on;

% Plot constellation points as black circles
plot(constellation_fig2(:,1), constellation_fig2(:,2), 'ko', 'MarkerSize', 10, 'LineWidth', 2);

% Add text labels for constellation points
for i = 1:size(constellation_fig2, 1)
    text(constellation_fig2(i,1), constellation_fig2(i,2)+0.5*sign(constellation_fig2(i,2)), ...
        ['a_' num2str(i-1)], 'HorizontalAlignment', 'center', 'FontSize', 12);
end

% Label axes
xlabel('\phi_2(t)');
ylabel('\phi_3(t)');
title('Decision Boundaries for Figure 2 Constellation');
axis([-5 5 -2 2]);

% Compute and plot decision boundaries (Perpendicular Bisectors)
% Since the constellation points are linear along the x-axis at y = 1 and y = -1, the decision boundaries are vertical lines
for i = 1:2:size(constellation_fig2, 1) - 2
    x_mid = (constellation_fig2(i,1) + constellation_fig2(i+2,1)) / 2;
    plot([x_mid, x_mid], [-2, 2], 'r--', 'LineWidth', 1.5);
end

legend('Constellation Points', 'Decision Boundaries');
hold off;

%% repeating Q2-c: Generate 10^7 random decimal digits (0-9) with equal probability

N = 10^7; % Total number of samples

% Generate random decimal digits between 0 and 9
digits = floor(10 * rand(1, N)); % Each digit from 0 to 9 has ~10% probability

%% Q2-d: Verify the Distribution of Generated Decimal Digits

% Count the number of times each decimal digit appears in the generated data
counts = histcounts(digits, -0.5:9.5); % Count the frequency of each digit from 0 to 9
probabilities = counts / N; % Calculate the frequency as a proportion of the total number of samples

% Output the counts and probabilities for each digit
disp('The number and probability of occurrence of each digit:');
for i = 0:9
    fprintf('Digit %d: Count = %d, Probability = %.6f\n', i, counts(i+1), probabilities(i+1));
end

%% Repeating Q2-e. Randomly generate 10^7 symbols from the constellation diagram in Figure 2

% Define the constellation points for Figure 2
constellation_fig2 = [
    -4,  1; % a8
    -4, -1; % a9
    -2,  1; % a4
    -2, -1; % a5
     0,  1; % a0
     0, -1; % a1
     2,  1; % a2
     2, -1; % a3
     4,  1; % a6
     4, -1; % a7
];

N = 10^7; % Total number of symbols to be generated

% Randomly generate symbols by indexing into the constellation
random_indices = randi([1, 10], 1, N); % Random indices from 1 to 10
random_symbols_fig2 = constellation_fig2(random_indices, :); % Randomly generated symbols from Figure 2 constellation

%% Repeating Q2-f. Count the number of occurrences of each of the 10^7 symbols from Figure 2

% Count the number of occurrences for each symbol in the generated symbols
% Using the same binning strategy for Figure 2 constellation points
symbol_counts = histcounts(random_indices, 0.5:1:10.5); % Count occurrences for each symbol (from index 1 to 10)
symbol_probabilities = symbol_counts / N; % Calculate probabilities for each symbol

% Output the counts and probabilities for each symbol
disp('The number and probability of occurrence of each symbol:');
for i = 1:length(symbol_counts)
    fprintf('Symbol a_%d: Count = %d, Probability = %.6f\n', i-1, symbol_counts(i), symbol_probabilities(i));
end

%% Repeating Q2-g. Generate 10^7 Gaussian noise samples with zero mean
SNR = 30; % Signal-to-Noise Ratio in dB
T = 1; % Time duration for transmission
Es = mean(sum(constellation_fig2.^2, 2)); % Average constellation energy for Figure 2
Ps = Es / T; % Average signal power
Pn = Ps / (10^(SNR / 10)); % Calculate noise power based on SNR
noise_std = sqrt(Pn / 2); % Standard deviation per dimension for 2D noise
noise = noise_std * randn(N, 2); % Generate Gaussian noise with zero mean for 2D constellation

%% Repeating Q2-h. Add noise to random symbols and perform ML detection
noisy_symbols = random_symbols_fig2 + noise; % Add noise to transmitted symbols

% Perform ML detection by finding the nearest constellation point
% Use knnsearch to find the closest point in the constellation to each received symbol
detected_symbols_indices = knnsearch(constellation_fig2, noisy_symbols); 

% Compute detection error by comparing detected symbols with original transmitted symbols
errors = sum(detected_symbols_indices ~= random_indices'); % Count the number of errors
error_probability = errors / N; % Calculate the probability of symbol detection error
disp(['Symbol detection error probability: ', num2str(error_probability)]);

%% Repeating Q2-i. Repeat Noise Generation and ML Detection for SNR=60 dB
SNR = 60; % Define new SNR value
Pn = Ps / (10^(SNR / 10)); % Calculate new noise power based on SNR=60 dB
noise_std = sqrt(Pn / 2); % Calculate standard deviation for 2D noise (per dimension)

% Generate Gaussian noise samples for SNR=60 dB
noise = noise_std * randn(N, 2); % 2D Gaussian noise with zero mean

% Add noise to transmitted symbols
noisy_symbols = random_symbols_fig2 + noise; % Add noise to the original symbols from Figure 2

% Nearest neighbor detection (ML Detection)
detected_symbols_indices = knnsearch(constellation_fig2, noisy_symbols); % Find the nearest constellation point

% Compute detection error
errors = sum(detected_symbols_indices ~= random_indices'); % Count the number of errors
error_probability_snr60 = errors / N; % Calculate the probability of symbol detection error

% Display the probability of error for SNR=60 dB
disp(['Symbol detection error probability (SNR=60): ', num2str(error_probability_snr60)]);