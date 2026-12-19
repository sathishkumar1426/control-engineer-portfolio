%% Generic attitude-loop control demonstration
% Educational example only. Not flight-control software.
clear; clc; close all;

wn = 2.0;          % illustrative plant natural frequency, rad/s
zeta = 0.35;       % illustrative damping ratio
Kp = 3.0;          % illustrative proportional gain
Kd = 1.2;          % illustrative derivative gain

if exist('tf','file') ~= 2
    error('This demo requires Control System Toolbox (tf/feedback/step).');
end
s = tf('s');
G = wn^2 / (s^2 + 2*zeta*wn*s);
C = Kp + Kd*s;
T = feedback(C*G, 1);

fprintf('Closed-loop poles:\n');
disp(pole(T));
info = stepinfo(T);
disp('Step-response metrics:');
disp(info);

figure('Name','Generic attitude command tracking');
step(T, 8); grid on;
title('Generic unity-feedback response');
ylabel('Normalized output');
