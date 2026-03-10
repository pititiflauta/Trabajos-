% Implementamos Padñe para f(x) = e^x

a_e = [1 1 1/2 1/6 1/24 1/120 1/720];
[p_e, q_e] = pade_manual(a_e, 3, 3);

disp('Coeficientes del numerador P:'); disp(p_e');
disp('Coeficientes del denominador Q:'); disp(q_e');


xx_e = linspace(-4, 4, 200);
yy_e = (p_e(1) + p_e(2)*xx_e + p_e(3)*xx_e.^2 + p_e(4)*xx_e.^3) ./ (q_e(1) + q_e(2)*xx_e + q_e(3)*xx_e.^2 + q_e(4)*xx_e.^3);

% función real

xx_er = linspace(-4, 4, 200);
yy_er = exp(xx_er);

% Taylor

yy_etay = 1 + xx_e + a_e(2).*xx_e.^2 + a_e(3).*xx_e.^3 + a_e(4).*xx_e.^4 + a_e(5).*xx_e.^5 + a_e(6).*xx_e.^6;
error_abs_t = abs(yy_etay - yy_e);

figure; hold on;
plot (xx_er, yy_er, "r","LineWidth", 3, "DisplayName", "Función Real");
plot(xx_e, yy_e, "b--","LineWidth",1.5, "DisplayName", "Aproximación Padé");
plot(xx_e, yy_etay, "g--", "LineWidth",2, "DisplayName","Taylor")
grid on;
xlabel("x"), ylabel("y");
legend('Location', 'northwest');
title("Aproximación de Padé")
hold off;

% Implementamos Padé para f(x) = 1/(1+x²)

a = [1 0 -1 0 1]; % Coeficientes hasta grado 4
[p, q] = pade_manual(a, 2, 2);

disp('Coeficientes del numerador P:'); disp(p');
disp('Coeficientes del denominador Q:'); disp(q');

% Hemos obbtenido una resonstrucción de la misma función

% Montamos la función

xx = linspace(-10,10,1000);
yy = (p(1)) ./ (1 + q(3) * xx.^2);

% Taylor

xx_t = linspace(-1.5,1.5,100);
yy_t = a(1) + a(3)*xx_t.^2 + a(5)*xx_t.^4;

% Función real

xx_r = linspace(-10,10,1000);
yy_r = 1 ./ (1+xx_r.^2);

figure; hold on;
plot (xx_r, yy_r, "r","LineWidth", 3, "DisplayName", "Función Real");
plot(xx, yy, "b--","LineWidth",1.5, "DisplayName", "Aproximación");
plot(xx_t, yy_t, "g--","LineWidth",2,"DisplayName","Taylor")
grid on;
xlabel("x"), ylabel("y");
legend('Location', 'northwest');
title("Aproximación de Padé")
hold off;

% Error absoluto

figure; hold on;
error_abs = abs(yy_er - yy_e);
plot(xx_e, error_abs, "r-", "DisplayName","Error Padé");
grid on;
xlabel("x"), ylabel("Error");
legend("Location","northwest");

plot(xx_e, error_abs_t, "g-", "DisplayName","Error Taylor");
hold off;

% Error Runge

xx_t = linspace(-3,3,100);
yy_r = 1 ./ (1+xx_t.^2);
yy = (p(1)) ./ (1 + q(3) * xx_t.^2);
yy_t = a(1) + a(3)*xx_t.^2 + a(5)*xx_t.^4;

figure; hold on;
error_abs_rt =  abs(yy_t - yy_r);
error_abs_r = abs(yy - yy_r);
plot(xx_t, error_abs_rt, "g-","DisplayName","Error Taylor")
grid on;
xlabel("x"), ylabel("Error");
legend("Location","northwest");
plot(xx_t, error_abs_r, "r-", "DisplayName","Error Padé")

hold off;
