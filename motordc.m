function dx = dc_motor_model(t, x, V)
    % x = [i; omega; theta]
    i = x(1);
    omega = x(2);
    theta = x(3);

    % Parámetros
    R = 2;
    L = 0.023;
    Ke = 0.01;
    Kt = 0.01;
    J = 0.001;
    B = 0.0012;

    % Ecuaciones
    di_dt = (V - R*i - Ke*omega)/L;
    domega_dt = (Kt*i - B*omega)/J;
    dtheta_dt = omega;

    dx = [di_dt; domega_dt; dtheta_dt];
end

clear; clc; close all;

x0 = [0; 0; 0];      % Condiciones iniciales: i=0, omega=0, theta=0
V = 5;              % Voltaje de alimentación [V]
tspan = [0 10];     % Tiempo de simulación

[t, x] = ode45(@(t,x) dc_motor_model(t,x,V), tspan, x0);

i = x(:,1);
omega = x(:,2);
theta = x(:,3);

% Graficar resultados
figure;

subplot(3,1,2);
plot(t, omega, 'LineWidth',1.4); ylabel('\omega [rad/s]'); title('Velocidad angular'); grid on;

subplot(3,1,1);
plot(t, theta, 'LineWidth',1.4); ylabel('\theta [rad]'); xlabel('Tiempo [s]'); title('Posición angular'); grid on;
