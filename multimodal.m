clc;
clear;
close all;

%% Create Main Dashboard Window
fig = uifigure('Name','Multimodal Patient Monitoring Dashboard',...
               'Position',[100 100 1000 520]);

%% ECG Plot
ecgAxes = uiaxes(fig,'Position',[30 260 620 220]);
title(ecgAxes,'ECG Signal');
xlabel(ecgAxes,'Time (s)');
ylabel(ecgAxes,'Amplitude');
grid(ecgAxes,'on');

%% Respiration Plot
respAxes = uiaxes(fig,'Position',[30 30 620 200]);
title(respAxes,'Respiration Signal');
xlabel(respAxes,'Time (s)');
ylabel(respAxes,'Amplitude');
grid(respAxes,'on');

%% Vital Parameter Displays
uilabel(fig,'Position',[720 420 200 25],'Text','Heart Rate');
hrValue = uilabel(fig,'Position',[720 395 200 30],'FontSize',20,'Text','--');

uilabel(fig,'Position',[720 340 200 25],'Text','SpO₂');
spo2Value = uilabel(fig,'Position',[720 315 200 30],'FontSize',20,'Text','--');

uilabel(fig,'Position',[720 260 200 25],'Text','Blood Pressure');
bpValue = uilabel(fig,'Position',[720 235 200 30],'FontSize',20,'Text','--');

uilabel(fig,'Position',[720 180 200 25],'Text','Temperature');
tempValue = uilabel(fig,'Position',[720 155 200 30],'FontSize',20,'Text','--');

%% Status Indicator
statusLamp = uilamp(fig,'Position',[760 80 40 40],'Color','green');
statusText = uilabel(fig,'Position',[720 50 200 25],'Text','Patient Stable');

%% Simulation Settings
fs = 250;        % Sampling frequency
t = 0;
window = 6;      % Display last 6 seconds

timeBuffer = [];
ecgBuffer = [];
respBuffer = [];

%% Real-Time Monitoring Loop
while isvalid(fig)

    % Generate ECG Signal (Simulated)
    newTime = t:1/fs:t+1;
    ecg = 1.2*sin(2*pi*1.2*newTime) + 0.25*randn(size(newTime));

    % Generate Respiration Signal
    resp = 0.8*sin(2*pi*0.25*newTime) + 0.05*randn(size(newTime));

    % Store Data
    timeBuffer = [timeBuffer newTime];
    ecgBuffer  = [ecgBuffer ecg];
    respBuffer = [respBuffer resp];

    % Maintain Sliding Window
    idx = timeBuffer > (timeBuffer(end)-window);
    timeBuffer = timeBuffer(idx);
    ecgBuffer  = ecgBuffer(idx);
    respBuffer = respBuffer(idx);

    % Plot Signals
    plot(ecgAxes,timeBuffer,ecgBuffer,'LineWidth',1.3);
    plot(respAxes,timeBuffer,respBuffer,'LineWidth',1.3);

    xlim(ecgAxes,[timeBuffer(1) timeBuffer(end)]);
    xlim(respAxes,[timeBuffer(1) timeBuffer(end)]);

    %% Simulated Vital Signs
    HR   = 72 + randi([-6 6]);
    SpO2 = 97 + randi([-2 1]);
    SYS  = 120 + randi([-10 10]);
    DIA  = 80 + randi([-5 5]);
    Temp = 36.8 + randn*0.2;

    %% Update Dashboard Values
    hrValue.Text   = sprintf('%d bpm',HR);
    spo2Value.Text = sprintf('%d %%',SpO2);
    bpValue.Text   = sprintf('%d / %d mmHg',SYS,DIA);
    tempValue.Text = sprintf('%.1f °C',Temp);

    %% Alert Detection (Multimodal Logic)
    if SpO2 < 92 || HR > 110 || SYS > 150 || Temp > 38
        statusLamp.Color = 'red';
        statusText.Text = '⚠ Clinical Alert';
    else
        statusLamp.Color = 'green';
        statusText.Text = 'Patient Stable';
    end

    pause(1);
    t = t + 1;
end

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
