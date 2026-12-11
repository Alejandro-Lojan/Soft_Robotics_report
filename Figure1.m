%%
clear; clc; close all;

% --- Simulation parameters ---
L = 90;
R = 4.5;
tilt_y = 0.15;
tilt_x = -0.05;

% --- Cylinder generation ---
n_z = 100;
n_theta = 50;
z = linspace(0, L, n_z)';
theta = linspace(0, 2*pi, n_theta);

[Theta, Z] = meshgrid(theta, z);
X_cyl = R * cos(Theta) + tilt_x * (Z / L);
Y_cyl = R * sin(Theta) + tilt_y * (Z / L);

% --- Fiber generation ---
t = linspace(0, 1, 300);
Z_f = L * t;

X_tilt = tilt_x * t;
Y_tilt = tilt_y * t;

turns_A = -108 / 360;
start_phase_A = 1.9 * pi; 
X_A = R * cos(2 * pi * turns_A * t + start_phase_A) + X_tilt;
Y_A = R * sin(2 * pi * turns_A * t + start_phase_A) + Y_tilt;

phase_B = 1.9 * pi;
X_B = R * cos(phase_B) + X_tilt;
Y_B = R * sin(phase_B) + Y_tilt;

turns_C = 108 / 360;
start_phase_C = 1.9 * pi;
X_C = R * cos(2 * pi * turns_C * t + start_phase_C) + X_tilt;
Y_C = R * sin(2 * pi * turns_C * t + start_phase_C) + Y_tilt;

% --- 3D Visualization ---
figure('Color', 'w', 'Position', [100, 80, 950, 720]);
hold on; grid on; axis equal;

surf(X_cyl, Y_cyl, Z, 'FaceColor', [0.85 0.88 0.92], 'FaceAlpha', 0.25, ...
     'EdgeColor', [0.6 0.6 0.6], 'EdgeAlpha', 0.25);

plot3(X_cyl(1,:), Y_cyl(1,:), Z(1,:), 'k-', 'LineWidth', 1.2);
plot3(X_cyl(end,:), Y_cyl(end,:), Z(end,:), 'k-', 'LineWidth', 1.2);

hA = plot3(X_A, Y_A, Z_f, 'Color', [31, 119, 180]/255, 'LineWidth', 4.5);
hB = plot3(X_B, Y_B, Z_f, 'Color', [44, 160, 44]/255, 'LineWidth', 4.5);
hC = plot3(X_C, Y_C, Z_f, 'Color', [255, 127, 14]/255, 'LineWidth', 4.5);

% --- LaTeX labels and formatting ---
text(R*1.28*cos(1.75*pi), R*1.28*sin(1.75*pi), -0.15, '$\gamma_2$', ...
     'Interpreter', 'latex', 'Color', [31, 119, 180]/255, 'FontSize', 14);

text(X_A(end)*1.18, Y_A(end)*1.18, L+0.15, '$\gamma_2$', ...
     'Interpreter', 'latex', 'Color', [31, 119, 180]/255, 'FontSize', 14);
text(X_B(end)*1.18, Y_B(end)*1.18, L+0.25, '$\gamma_1$', ...
     'Interpreter', 'latex', 'Color', [44, 160, 44]/255, 'FontSize', 14);
text(X_C(end)*1.18, Y_C(end)*1.18, L+0.15, '$\gamma_3$', ...
     'Interpreter', 'latex', 'Color', [255, 127, 14]/255, 'FontSize', 14);

ax = gca;
ax.TickLabelInterpreter = 'latex';
ax.FontSize = 11;

xlabel('$X$', 'Interpreter', 'latex', 'FontSize', 13);
ylabel('$Y$', 'Interpreter', 'latex', 'FontSize', 13);
zlabel('$Z$ (Length)', 'Interpreter', 'latex', 'FontSize', 13);
title('Robot design with fibers $\gamma_1$, $\gamma_2$, and $\gamma_3$.', ...
      'Interpreter', 'latex', 'FontSize', 14);

legend([hB, hA, hC], ...
       {'Fiber $\gamma_1$ (Straight)', ...
        'Fiber $\gamma_2$ (Helical $-108^\circ$)', ...
        'Fiber $\gamma_3$ (Helical $+108^\circ$)'}, ...
       'Interpreter', 'latex', 'Location', 'eastoutside', 'FontSize', 11, 'Box', 'on');

view(-38, 18);
hold off;
