%% Representación 3D de las ecuaciones cinemáticas y estáticas (Barra de Cosserat)
clear; clc; close all;

% --- 1. Parámetros geométricos y físicos del cilindro ---
L = 4.0;                % Longitud de referencia del cilindro (z in [0, L])
R_cyl = 0.45;           % Radio de la sección transversal del cilindro
zeta_hat = 1.0;         % Factor de escala/crecimiento de referencia (\hat{\zeta})

% Rigidez mecánica (constitutiva)
E = 1e5;                % Módulo de Young [Pa]
G = E / (2*(1 + 0.45)); % Módulo de cortante [Pa]
A = pi * R_cyl^2;       % Área transversal
EA = E * A;             % Rigidez axial
I = (pi/4) * R_cyl^4;   % Momento de inercia de área
J = 2 * I;              % Momento polar de inercia
K_bt = diag([E*I, E*I, G*J]); % Matriz de rigidez a flexión y torsión
K_bt_inv = inv(K_bt);         % Inversa de la matriz de rigidez

% Curvatura y elongación intrínseca/actuada
u_star = [0.28; -0.15; 0.25]; % [u1; u2; u3] (flexión en X, Y y torsión en Z)
zeta_star = 1.05;             % Elongación axial base (\zeta > 1 estira el cilindro)

% --- 2. Cargas externas distribuidas (f y l) y en la base ---
f_ext = [0.0; 0.0; -0.8];     % Fuerza distribuida por unidad de longitud
l_ext = [0.0; 0.0; 0.0];      % Momento distribuido por unidad de longitud

% Condiciones iniciales en z = 0
r0 = [0; 0; 0];               % Posición inicial
R0 = eye(3);                  % Directores iniciales: d1=[1;0;0], d2=[0;1;0], d3=[0;0;1]
n0 = [0.4; -0.2; 3.5];        % Fuerza interna inicial n(0)
m0 = [0.1; 0.2; 0.05];        % Momento interno inicial m(0)

y0 = [r0; R0(:); n0; m0];

% --- 3. Definición del sistema de EDOs sin funciones locales ---
skew = @(v) [0, -v(3), v(2); v(3), 0, -v(1); -v(2), v(1), 0];
u_loc = @(y) K_bt_inv * (reshape(y(4:12), 3, 3)' * y(16:18)) + u_star;
zeta_val = @(y) zeta_star + (y(10:12)' * y(13:15)) / EA;

drdz = @(y) zeta_val(y) * y(10:12);
dRdz = @(y) zeta_hat * reshape(y(4:12), 3, 3) * skew(u_loc(y));
dndz = -zeta_hat * f_ext;
dmdz = @(y) -cross(drdz(y), y(13:15)) - zeta_hat * l_ext;

ode_fun = @(z, y) [drdz(y); reshape(dRdz(y), 9, 1); dndz; dmdz(y)];

% Integración espacial (z de 0 a L)
z_span = linspace(0, L, 120);
[z, Y] = ode45(ode_fun, z_span, y0);

N = length(z);
r = Y(:, 1:3);                % Línea central r(z)
d1 = zeros(N, 3); d2 = zeros(N, 3); d3 = zeros(N, 3);
for k = 1:N
    Rk = reshape(Y(k, 4:12), 3, 3);
    d1(k, :) = Rk(:, 1)';
    d2(k, :) = Rk(:, 2)';
    d3(k, :) = Rk(:, 3)';
end

% --- 4. Reconstrucción de la superficie del cilindro ---
n_theta = 48;
theta = linspace(0, 2*pi, n_theta);
Xc = zeros(N, n_theta); Yc = zeros(N, n_theta); Zc = zeros(N, n_theta);

for k = 1:N
    for j = 1:n_theta
        punto_secc = r(k, :)' + R_cyl * (cos(theta(j))*d1(k, :)' + sin(theta(j))*d2(k, :)');
        Xc(k, j) = punto_secc(1);
        Yc(k, j) = punto_secc(2);
        Zc(k, j) = punto_secc(3);
    end
end

% --- 5. Visualización 3D ---
figure('Color', 'w', 'Position', [100, 80, 950, 720]);
hold on; grid on; axis equal;

% Malla semitransparente del cilindro deformado
surf(Xc, Yc, Zc, 'FaceColor', [0.85 0.88 0.92], 'FaceAlpha', 0.25, ...
     'EdgeColor', [0.6 0.6 0.6], 'EdgeAlpha', 0.25);

% Tapas inferior (z=0) y superior (z=L)
plot3(Xc(1,:), Yc(1,:), Zc(1,:), 'k-', 'LineWidth', 1.2);
plot3(Xc(end,:), Yc(end,:), Zc(end,:), 'k-', 'LineWidth', 1.2);

% Línea central r(z)
h_r = plot3(r(:,1), r(:,2), r(:,3), 'k--', 'LineWidth', 2.0);

% Tríadas de directores locales {d1, d2, d3} a lo largo de z
idx_frames = round(linspace(1, N, 6));
scale_d = 0.55;
for k = idx_frames
    h_d1 = quiver3(r(k,1), r(k,2), r(k,3), d1(k,1), d1(k,2), d1(k,3), scale_d, ...
                   'r', 'LineWidth', 1.8, 'MaxHeadSize', 0.5);
    h_d2 = quiver3(r(k,1), r(k,2), r(k,3), d2(k,1), d2(k,2), d2(k,3), scale_d, ...
                   'm', 'LineWidth', 1.8, 'MaxHeadSize', 0.5);
    h_d3 = quiver3(r(k,1), r(k,2), r(k,3), d3(k,1), d3(k,2), d3(k,3), scale_d, ...
                   'b', 'LineWidth', 2.0, 'MaxHeadSize', 0.5);
end

% Vector de fuerza distribuida externa f en un punto intermedio
mid = round(N/2);
h_fext = quiver3(Xc(mid,1)+0.3, Yc(mid,1), Zc(mid,1), f_ext(1), f_ext(2), f_ext(3), 0.6, ...
                 'Color', [0.5 0 0], 'LineWidth', 2, 'MaxHeadSize', 0.6);

% Etiquetas matemáticas en LaTeX
text(r(1,1)-0.25, r(1,2)-0.25, r(1,3), '$z = 0$', 'Interpreter', 'latex', 'FontSize', 13);
text(r(end,1)+0.15, r(end,2), r(end,3)+0.15, '$z = L$', 'Interpreter', 'latex', 'FontSize', 13);
text(r(end,1)+scale_d*d3(end,1), r(end,2)+scale_d*d3(end,2), r(end,3)+scale_d*d3(end,3)+0.1, ...
     '$\mathbf{d}_3(L)$', 'Interpreter', 'latex', 'FontSize', 13, 'Color', 'b');
text(Xc(mid,1)+0.35, Yc(mid,1), Zc(mid,1)-0.2, '$\hat{\zeta}\mathbf{f}$', ...
     'Interpreter', 'latex', 'FontSize', 13, 'Color', [0.5 0 0]);

xlabel('$X$', 'Interpreter', 'latex', 'FontSize', 13);
ylabel('$Y$', 'Interpreter', 'latex', 'FontSize', 13);
zlabel('$Z$ (Longitudinal)', 'Interpreter', 'latex', 'FontSize', 13);
title('Kinematic model representation', 'FontSize', 13);

% legend([h_r, h_d1, h_d2, h_d3, h_fext], ...
%        {'Línea central $\mathbf{r}(z)$', ...
%         'Director normal $\mathbf{d}_1(z)$', ...
%         'Director binormal $\mathbf{d}_2(z)$', ...
%         'Director tangente $\mathbf{d}_3(z)$', ...
%         'Carga distribuida $\hat{\zeta}\mathbf{f}$'}, ...
%        'Interpreter', 'latex', 'Location', 'eastoutside', 'FontSize', 10);

view(-38, 18);
hold off;



