clc;clear;close all;
%% a. Generate a sinc pulse and draw
% Parameter setting
T = 1; % Sign period
Ns = 10; % Pulse period
Fs = 100; % Sampling frequency (100 points per symbol)
t = linspace(-Ns*T, Ns*T, 2*Ns*Fs + 1); % time axis
p_t = sinc(t/T); % Generate sinc pulse

% Draw the sinc pulse
figure;
plot(t, p_t, 'b');
xlabel('Time (seconds)', 'FontSize', 12);
ylabel('amplitude', 'FontSize', 12);
title('Sinc pulse', 'FontSize', 14);
grid on;

%% b. Normalized sinc pulse power
p_t_normalized = p_t / sqrt(sum(p_t.^2)); % Normalized power
power_normalized = sum(p_t_normalized.^2); % Verify the normalized power
disp(['Normalized Power of Sinc Pulse: ', num2str(power_normalized)]);

% Normalized sinc pulses are drawn
figure;
plot(t, p_t_normalized, 'r');
xlabel('Time (seconds)', 'FontSize', 12);
ylabel('amplitude', 'FontSize', 12);
title('Sinc pulse', 'FontSize', 14);
grid on;

%% c. Generate sinc pulse with time delay and draw
delay_samples = Fs; % Delay the number of sampling points corresponding to a symbol period
x = [p_t_normalized, zeros(1, delay_samples)]; % Trailing zero
y = [zeros(1, delay_samples), p_t_normalized]; % Zero at the beginning

% Adjust timeline
t_extended = linspace(-Ns*T, (Ns+1)*T, length(x));

% Draw two pulses
figure;
plot(t_extended, x, 'b', 'DisplayName', 'The original Sinc pulse');
hold on;
plot(t_extended, y, 'r', 'DisplayName', 'Time delay Sinc pulse');
xlabel('Time (seconds)', 'FontSize', 12);
ylabel('amplitude', 'FontSize', 12);
title('Original Sinc pulse with time delay', 'FontSize', 14);
legend('show', 'FontSize', 12);
grid on;

%% e: Numerically Calculate the Integral of p(t)*p(t-T) for Different Ns
% Calculate the integral for shift-orthogonal verification with different Ns

% Define different Ns values for testing
Ns_values = [10, 25, 50, 100, 200];

fprintf('Q3-e: Numerical Integration Results for Sinc Pulse:\n');
fprintf('Ns\tIntegral\n');
for i = 1:length(Ns_values)
    Ns_current = Ns_values(i);
    t_half_current = Ns_current/2 * T;
    
    % Time vector
    t_current = -t_half_current : Ts : t_half_current;
    
    % Generate sinc pulse, handle t=0
    p_t_current = sin(pi * T * t_current) ./ (pi * T * t_current);
    p_t_current(t_current == 0) = 1;
    
    % Normalize power to 1
    power_current = sum(p_t_current.^2) * Ts;
    p_t_normalized_current = p_t_current / sqrt(power_current);
    
    % Number of samples to shift by T seconds
    shift_samples_current = round(T / Ts);  % 100 samples
    
    % Create shifted pulse
    p_t_shifted_current = [zeros(1, shift_samples_current), p_t_normalized_current(1:end-shift_samples_current)];
    
    % Calculate integral approximation
    integral_val = sum(p_t_normalized_current .* p_t_shifted_current) * Ts;
    
    % Display the result
    fprintf('%d\t%.6f\n', Ns_current, integral_val);
end

%% repeatingQ3-a: Generate and Plot SRRC Pulse

% Parameters
T = 1;% Symbol period (seconds)
Ts = 1e-2;% Sampling period (seconds)
Ns = 10;% Number of symbol periods
alpha = 0.5; % Roll-off factor 
span = Ns;% Span in symbol periods
sps = T / Ts% Samples per symbol

% Generate SRRC pulse using rcosdesign
p_srrc = rcosdesign(alpha, span, sps, 'sqrt');

% Generate time vector for SRRC pulse
t_half = span/2 * T;
t = linspace(-t_half, t_half, length(p_srrc));

% Plot SRRC pulse
figure;
plot(t, p_srrc, 'b-', 'LineWidth', 1);
xlabel('Time (s)','FontSize', 12);
ylabel('p(t)','FontSize', 12);
title('repeatingQ3-a: SRRC Pulse with \alpha = 0.5','FontSize', 14);
grid on;
%% repeatingQ3-b: Normalize the Power of the SRRC Pulse
% Normalize the SRRC pulse such that its total power is one.

% Calculate the power of the SRRC pulse
power_srrc = sum(p_srrc.^2) * Ts;

% Normalize the SRRC pulse
p_srrc_normalized = p_srrc / sqrt(power_srrc);

% Calculate normalized power to verify
normalized_power_srrc = sum(p_srrc_normalized.^2) * Ts;

% Display the normalized power
fprintf('repeatingQ3-b: Normalized Power of SRRC Pulse = %.5f\n', normalized_power_srrc);

% Plot normalized SRRC pulse
figure;
plot(t, p_srrc_normalized, 'b-', 'LineWidth', 1);
xlabel('Time (s)','FontSize', 12);
ylabel('p(t)','FontSize', 12);
title('repeatingQ3-b: SRRC Pulse with \alpha = 0.5','FontSize', 14);
grid on;

%% repeatingQ3-c. Generate Delayed SRRC Pulse
% Number of samples to delay by T seconds
delay_samples = round(T / Ts);  % Corresponding to one symbol period delay

% Create original and delayed versions of the SRRC pulse
x = [p_srrc_normalized, zeros(1, delay_samples)]; % Original pulse with trailing zeros
y = [zeros(1, delay_samples), p_srrc_normalized]; % Delayed pulse with leading zeros

% Adjust timeline for the extended pulse
t_extended = linspace(-t_half, t_half + T, length(x));

% Plot the original and delayed SRRC pulses
figure;
plot(t_extended, x, 'b', 'DisplayName', 'Original SRRC Pulse');
hold on;
plot(t_extended, y, 'r', 'DisplayName', 'Delayed SRRC Pulse (\alpha = 0.5)');
xlabel('Time (seconds)', 'FontSize', 12);
ylabel('Amplitude', 'FontSize', 12);
title('Original and Delayed SRRC Pulse (\alpha = 0.5)', 'FontSize', 14);
legend('show', 'FontSize', 12);
grid on;

%% repeatingQ3-e: Numerically Calculate the Integral of p(t)*p(t-T) for Different Ns
% Calculate the integral for shift-orthogonal verification with different Ns.

% Define different Ns values for testing
Ns_values = [10, 25, 50, 100, 200];

fprintf('repeatingQ3-e: Numerical Integration Results for SRRC Pulse:\n');
fprintf('Ns\tIntegral\n');

for i = 1:length(Ns_values)
    Ns_current = Ns_values(i);
    span_current = Ns_current;
    
    % Generate SRRC pulse with current Ns
    p_srrc_current = rcosdesign(alpha, span_current, sps, 'sqrt');
    
    % Generate time vector
    t_half_current = span_current/2 * T;
    t_current = linspace(-t_half_current, t_half_current, length(p_srrc_current));
    
    % Normalize power to 1
    power_current = sum(p_srrc_current.^2) * Ts;
    p_srrc_normalized_current = p_srrc_current / sqrt(power_current);
    
    % Number of samples to shift by T seconds
    shift_samples_current = round(T / Ts);  % 100 samples
    
    % Create shifted SRRC pulse
    p_srrc_shifted_current = [zeros(1, shift_samples_current), p_srrc_normalized_current(1:end-shift_samples_current)];
    
    % Calculate integral approximation
    integral_val_srrc = sum(p_srrc_normalized_current .* p_srrc_shifted_current) * Ts;
    
    % Display the result
    fprintf('%d\t%.5f\n', Ns_current, integral_val_srrc);
end