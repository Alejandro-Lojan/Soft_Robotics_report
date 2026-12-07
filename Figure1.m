%%
% MATLAB script para graficar las fibras gamma_1, gamma_2 y gamma_3 en un cilindro inclinado
clear; clc; close all;

% --- Parámetros de la simulación ---
L = 90;                 % Altura del cilindro (Z = L)
R = 4.5;               % Radio del cilindro
tilt_y = 0.15;         % Inclinación/Deformación en Y
tilt_x = -0.05;        % Inclinación/Deformación en X

% --- Creación del Cilindro ---
n_z = 100;             % Puntos a lo largo de Z
n_theta = 50;          % Puntos en la circunferencia
z = linspace(0, L, n_z)';
theta = linspace(0, 2*pi, n_theta);

[Theta, Z] = meshgrid(theta, z);
X_cyl = R * cos(Theta) + tilt_x * (Z / L);
Y_cyl = R * sin(Theta) + tilt_y * (Z / L);

% --- Generación de las Fibras ---
t = linspace(0, 1, 300); % Parámetro de 0 a 1 para interpolar la altura
Z_f = L * t;

% Ajuste de inclinación para las fibras (idéntico al cilindro)
X_tilt = tilt_x * t;
Y_tilt = tilt_y * t;

% 1. Fiber gamma_2 (Azul, Helicoidal a -108 grados)
turns_A = -108 / 360;  % -0.3 vueltas (-108°)
start_phase_A = 1.9 * pi; 
X_A = R * cos(2 * pi * turns_A * t + start_phase_A) + X_tilt;
Y_A = R * sin(2 * pi * turns_A * t + start_phase_A) + Y_tilt;

% 2. Fiber gamma_1 (Verde, Recta)
phase_B = 1.9 * pi;
X_B = R * cos(phase_B) + X_tilt;
Y_B = R * sin(phase_B) + Y_tilt;

% 3. Fiber gamma_3 (Naranja, Helicoidal a +108 grados)
turns_C = 108 / 360;   % +0.3 vueltas (+108°)
start_phase_C = 1.9 * pi;
X_C = R * cos(2 * pi * turns_C * t + start_phase_C) + X_tilt;
Y_C = R * sin(2 * pi * turns_C * t + start_phase_C) + Y_tilt;

% --- Visualización 3D ---
figure('Color', 'w', 'Position', [100, 80, 950, 720]);
hold on; grid on; axis equal;

% Superficie semitransparente del cilindro (estilo Cosserat)
surf(X_cyl, Y_cyl, Z, 'FaceColor', [0.85 0.88 0.92], 'FaceAlpha', 0.25, ...
     'EdgeColor', [0.6 0.6 0.6], 'EdgeAlpha', 0.25);

% Tapas circulares base (z = 0) y superior (z = L)
plot3(X_cyl(1,:), Y_cyl(1,:), Z(1,:), 'k-', 'LineWidth', 1.2);
plot3(X_cyl(end,:), Y_cyl(end,:), Z(end,:), 'k-', 'LineWidth', 1.2);

% Graficar las fibras
hA = plot3(X_A, Y_A, Z_f, 'Color', [31, 119, 180]/255, 'LineWidth', 4.5); % Azul (gamma_2)
hB = plot3(X_B, Y_B, Z_f, 'Color', [44, 160, 44]/255, 'LineWidth', 4.5);   % Verde (gamma_1)
hC = plot3(X_C, Y_C, Z_f, 'Color', [255, 127, 14]/255, 'LineWidth', 4.5);  % Naranja (gamma_3)

% --- Etiquetas matemáticas en formato LaTeX ---
% Extremo inferior (z = 0)
text(R*1.28*cos(1.75*pi), R*1.28*sin(1.75*pi), -0.15, '$\gamma_2$', ...
     'Interpreter', 'latex', 'Color', [31, 119, 180]/255, 'FontSize', 14);

% Extremo superior (z = L)
text(X_A(end)*1.18, Y_A(end)*1.18, L+0.15, '$\gamma_2$', ...
     'Interpreter', 'latex', 'Color', [31, 119, 180]/255, 'FontSize', 14);
text(X_B(end)*1.18, Y_B(end)*1.18, L+0.25, '$\gamma_1$', ...
     'Interpreter', 'latex', 'Color', [44, 160, 44]/255, 'FontSize', 14);
text(X_C(end)*1.18, Y_C(end)*1.18, L+0.15, '$\gamma_3$', ...
     'Interpreter', 'latex', 'Color', [255, 127, 14]/255, 'FontSize', 14);

% --- Formato de Ejes, Grid y Leyenda (estilo LaTeX) ---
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


