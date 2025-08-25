%% a
% Student numbers correspond to signal values
student_id = [2, 1, 4, 3, 4, 1, 5];
signal_values = [3, -1, 5, -3, 5, -1, -5];

% Time range setting
T = 1; 
t = 0:T:(length(student_id)*T);

% figure
y = repelem(signal_values, T); % repeat T times

% Plot signal
figure ;
stairs(t, [y, y(end)], 'LineWidth', 2);
title('Student ID Signal Representation');
xlabel('Time (seconds)');
ylabel('Signal Value');
grid on;

% Set the range of axes
xlim([0 length(student_id)]);
ylim([min(signal_values)-1, max(signal_values)+1]);

%% b
% Student numbers
student_id = [2, 1, 4, 3, 4, 1, 5];

% Student numbers correspond to signal values (figure 2)
phi2_values = [0, 0, 2, 2, -2, -2, 4, 4, -4, -4]; 
phi3_values = [1, -1, 1, -1, 1, -1, 1, -1, 1, -1];

signal_phi2 = phi2_values(student_id + 1); 
signal_phi3 = phi3_values(student_id + 1); 

% definition
T = 1; 
fs = 1000; 
t = (0:1/fs:T-1/fs); 

phi2 = 1/sqrt(0.5*T) * [ones(1, fs*0.5), zeros(1, fs*0.5)];
phi3 = 1/sqrt(0.5*T) * [zeros(1, fs*0.5), -ones(1, fs*0.5)];

% Plot signal (figure 2)
full_signal = zeros(1, length(student_id) * length(t)); % Initialize the full signal
time_axis = (0:length(full_signal)-1) / fs; % complete time axis

% The combined basis function generates the complete signal
for i = 1:length(student_id)
    idx = (i-1)*length(t) + 1:i*length(t); 
    full_signal(idx) = signal_phi2(i) * phi2 + signal_phi3(i) * phi3;
end

% Plot signal figure (base figure 2)
figure ;
plot(time_axis, full_signal, 'LineWidth', 1.5);
title('Signal Representation of Student ID using Constellation 2');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
%% c&d Calculated energy 
% Student numbers
student_id = [2, 1, 4, 3, 4, 1, 5];

%c
% definition
constellation_1 = [-9, -7, -5, -3, -1, 0, 1, 3, 5, 7, 9]; 

% Map the student number to the constellation point in Figure 1
signal_constellation_1 = constellation_1(student_id + 1);

% Calculate
energy_constellation_1 = sum(signal_constellation_1 .^ 2);

% Display the total energy in Figure 1
fprintf('Total energy spent using constellation 1: %.2f\n', energy_constellation_1);

%d
% definition
phi2_values = [0, 0, 2, 2, -2, -2, 4, 4, -4, -4]; 
phi3_values = [1, -1, 1, -1, 1, -1, 1, -1, 1, -1];

% Map the student number to the constellation point in Figure 2
signal_phi2 = phi2_values(student_id + 1);
signal_phi3 = phi3_values(student_id + 1);

% Calculate
energy_constellation_2 = sum(signal_phi2 .^ 2 + signal_phi3 .^ 2);

% Display the total energy in Figure 2
fprintf('Total energy spent using constellation 2: %.2f\n', energy_constellation_2);

%% e&f Calculated average energy
% 1-e: Figure 1 
all_amplitudes_figure1 = [1, -1, 3, -3, 5, -5, 7, -7, 9, -9];
avg_energy_figure1 = mean(all_amplitudes_figure1.^2); % average energy
disp(['Average energy for Figure 1: ', num2str(avg_energy_figure1)]);

% 1-f: Figure 2 
phi2_all = [0, 0, 2, 2, -2, -2, 4, 4, -4, -4];
phi3_all = [1, -1, 1, -1, 1, -1, 1, -1, 1, -1];
avg_energy_figure2 = mean(phi2_all.^2 + phi3_all.^2); % average energy
disp(['Average energy for Figure 2: ', num2str(avg_energy_figure2)]);
