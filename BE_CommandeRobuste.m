
%% OIL TANKER - OPEN LOOP MODEL
% Crude oil / Shuttle tanker
% Fixed heading, 2D horizontal motion
%
% Inputs:
%   Fx_prop : Propulsion force X [N]
%   Fy_prop : Propulsion force Y [N]
%   Fdist_x : External disturbance X [N]
%   Fdist_y : External disturbance Y [N]
%
% Outputs:
%   X : Position X [m]
%   Y : Position Y [m]

clear;
clc;
close all;

%% 1. TANKER PARAMETERS FOR INGRID KNUTSEN

L = 257.8;             % Length [m]
W = 44;                % Width [m]
DWT = 111634;          % Deadweight [tonnes]
GT = 66038;            % Gross tonnage
% Provisional mass assumption
m = DWT * 1000;        % [kg]
%Damping of oiltanker in water coeffs
bx = 1e7;
by = 1e7;

fprintf('Assumed tanker mass: %.3e kg\n', m);

%% 2. TRANSFER FUNCTIONS

s = tf('s');
% Force -> Position
%This is the open loop plant, takes in force and outputs position
Gx = 1/(m*s^2 + bx*s);
Gy = 1/(m*s^2 + by*s);
% Propulsion forces -> Position
G_prop = [Gx  0;
          0   Gy];
% Disturbance forces -> Position
G_dist = [Gx  0;
          0   Gy];
% Complete open-loop model
% Input order: [Fx_prop, Fy_prop, Fdist_x, Fdist_y]
% Output order: [X, Y]
G_OL = [Gx  0   Gx  0;
        0   Gy  0   Gy];
%% 4. POLE ANALYSIS

disp('--- OPEN LOOP POLES ---');
pole(G_prop)

%% 5. STATE SPACE MODEL

% State vector: [X; Y; Vx; Vy]
A = [0 0 1 0;
     0 0 0 1;
     0 0 0 0;
     0 0 0 0];
B_matrix = [0     0     0     0;
            0     0     0     0;
            1/m   0     1/m   0;
            0     1/m   0     1/m];
C = [1 0 0 0;
     0 1 0 0];
D = zeros(2,4);
sys_OL = ss(A, B_matrix, C, D);

%% 6. FREQUENCY RESPONSE OPEN LOOP
%Double integrator

figure;
subplot(1,2,1);
bode(G_prop(1,1));
grid on;
title('X-axis');
subplot(1,2,2);
bode(G_prop(2,2));
grid on;
title('Y-axis');
sgtitle('Open Loop Bode Diagram - Tanker');
hold off;
step(Gx);
%% 
clear; clc; close all;

%% Simulation parameters
m = 111634000;
bx = 5e7;
by = 1e7;

s = tf('s');
Gx = 1/(m*s^2 + bx*s);
Gy = 1/(m*s^2 + by*s);

%% Open-loop simulation
t = 0:1:1000;

% Constant propulsion forces
Fx = 1e7;  % N
Fy = 2e7;  % N

x = lsim(Gx, Fx*ones(size(t)), t);
y = lsim(Gy, Fy*ones(size(t)), t);

%% Target position
target = [1000, 2000];

%% Animation
figure;
hold on;
grid on;
axis equal;

xlabel('X position [m]');
ylabel('Y position [m]');
title('Tanker - Open Loop Movement');

% Target
plot(target(1), target(2), 'rx', ...
    'MarkerSize', 12, 'LineWidth', 3);

% Tanker dimensions (simplified top view)
L = 257.8;
W = 44;

% Hull rectangle centred on origin
hull = [-W/2, -L/2;       % Port stern
         W/2, -L/2;       % Starboard stern
         W/2,  L/2-30;    % Starboard bow shoulder
         0,    L/2;       % Pointed bow
        -W/2,  L/2-30];   % Port bow shoulder

boat = patch(hull(:,1), hull(:,2), [0.2 0.5 0.8]);

% Centre of tanker
centre = plot(0, 0, 'ko','MarkerFaceColor', 'k');
% Trajectory
trajectory = animatedline('Color', 'b', 'LineWidth', 1.5);

% Axis limits
xlim([-500 1500]);
ylim([-500 3000]);

%% Animation of the boat moving in open loop
for k = 1:10:length(t)
    % Update hull position
    translatedHull = hull + [x(k), y(k)];
    set(boat, ...
        'XData', translatedHull(:,1), ...
        'YData', translatedHull(:,2));
    % Update centre
    set(centre, 'XData', x(k), 'YData', y(k));
    % Update trajectory
    addpoints(trajectory, x(k), y(k));
    drawnow;
    pause(0.02);
end

