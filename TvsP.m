% Comparación: Taylor vs Padé [2,2] para e^x
x = linspace(-4, 4, 1000);
y_real = exp(x);

% Polinomio de Taylor de grado 4
y_taylor = 1 + x + (x.^2)/2 + (x.^3)/6 + (x.^4)/24;

% Aproximante de Padé [2,2]
num = 1 + 0.5*x + (1/12)*x.^2;
den = 1 - 0.5*x + (1/12)*x.^2;
y_pade = num ./ den;

% Gráfico
figure;
plot(x, y_real, 'g', 'LineWidth', 2, 'DisplayName', 'exp(x) Real'); hold on;
plot(x, y_taylor, 'r--', 'LineWidth', 1.5, 'DisplayName', 'Taylor Grado 4');
plot(x, y_pade, 'b-.', 'LineWidth', 1.5, 'DisplayName', 'Padé [2,2]');

grid on;
ylim([0 20]);
title('Comparación: exp(x) vs Taylor vs Padé');
legend('Location', 'northwest');
xlabel('x'); ylabel('f(x)');

% Exportar para LaTeX (como vimos antes)
exportgraphics(gca, 'comparacion_pade.pdf', 'ContentType', 'vector');