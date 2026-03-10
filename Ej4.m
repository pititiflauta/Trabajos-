%% Ejercicio 4

clear all; 

% a) Cargar archivo
data = readmatrix('inter.csv');
x_raw = data(:,1);
y_raw = data(:,2);

%%b) Agrupar/Eliminar nodos repetidos (Newton requiere nodos distintos)
[x, idx] = unique(x_raw);
y = y_raw(idx);
n = length(x) - 1; % Grado del polinomio

% c) Tabla de diferencias

D = zeros(n+1,n+1);
D(:,1) = y;

for j = 2:n+1
    for i = j:n+1
        D(i,j) = (D(i,j-1) - D(i-1,j-1)) / (x(i) - x(i-(j-1)));
    end
end

% d) Evaluar polinomio interpolante

coef = diag(D);

x_plot = linspace(min(x)-0.5, max(x)+1.2, 100);
y_plot = coef(1);
temp_prod = 1;

for i = 1:n
    temp_prod = temp_prod .* (x_plot - x(i));
    y_plot = y_plot + coef(i+1) * temp_prod;
end

% e) Dibujar

figure;
plot(x, y, 'ro', 'MarkerSize', 8, 'LineWidth', 2); hold on;
plot(x_plot, y_plot, 'b-', 'LineWidth', 1.5);
grid on;
legend('Datos Originales', 'Polinomio de Newton');

% f) Construir y evaluar el spline cúbico

y_spline = spline(x, y, x_plot);

plot(x_plot, y_spline, 'g--', 'LineWidth', 1.5, 'DisplayName', 'Spline Cúbico');
legend show;
title('Comparación: Newton vs Spline Cúbico');

% g) ¿Cuál método recomendaría en la práctica? Justifique.

% En este caso es observable que el spline cúbico es mucho más estable, y
% es mucho más eficiente computacionalmente, sindo normalmente una
% complejidad de O(n)

% h) Cosntruya una situacion donde a los datos originales, le agregas, nuevos datos e interpolas.

x_new = [4 4.5];
y_new = [-1 5];

% Agregar nuevos datos a los originales
x_combined = [x; x_new'];
y_combined = [y; y_new'];

n_new = length(x_combined);

D_n = zeros(n_new,n_new);
D_n(1:n+1,1:n+1) = D;

D_n(:,1) = y_combined;

for i = n+2:n_new
    for j = 2:i
        D_n(i,j) = (D_n(i, j-1) - D_n(i-1,j-1)) / (x_combined(i) - x_combined(i-(j-1)));
    end
end

coef_new = diag(D_n);

for i = n+2:n_new
    temp_prod = temp_prod .* (x_plot - x_combined(i-1));
    y_plot = y_plot + coef_new(i) * temp_prod;
end

plot(x_new, y_new, 'go', 'MarkerSize', 8, 'LineWidth', 2, "DisplayName","Nuevos datos");
plot(x_plot, y_plot, 'y-', 'LineWidth', 1.5, "DisplayName","Nuevo Polinomio Newton");
grid on;
hold off;

%% Ejercicio 5: Estudio de Sensibilidad
delta = 0.1; % Cantidad pequena de perturbacion
k = floor(length(y)/2); % Elegimos un dato intermedio para perturbar
y_tilde = y;
y_tilde(k) = y(k) + delta; % a) Perturbar un solo dato

% b) Construir el nuevo polinomio 
p_orig = polyfit(x, y, n);
p_pert = polyfit(x, y_tilde, n);

x_fine = linspace(min(x), max(x), 500);
y_p = polyval(p_orig, x_fine);
y_p_tilde = polyval(p_pert, x_fine);

figure;
plot(x_fine, y_p_tilde, 'b-', 'LineWidth', 1.5, "DisplayName","Datos perturbados");
hold on;
plot(x, y, 'ro', 'MarkerSize', 8, 'LineWidth', 2);
plot(x, y_tilde, 'ro', 'MarkerSize', 8, 'LineWidth', 2);
plot(x_fine, y_p, 'r--', 'LineWidth', 1.5, "DisplayName","Datos originales");
xlabel("x"); ylabel("y")
grid on; hold off;

% c) Dibujar la diferencia |p(x) - p_tilde(x)|
diff_p = abs(y_p - y_p_tilde);
figure;
plot(x_fine, diff_p, 'r-', 'LineWidth', 1.5);
grid on;
title('Diferencia por perturbacion en un dato');
xlabel('x'); ylabel('|p(x) - p_{tilde}(x)|');

% d) Comparar magnitud de perturbacion con error maximo
err_max = max(diff_p);
fprintf('Perturbacion delta: %.4f\n', delta);
fprintf('Error maximo obtenido: %.4f\n', err_max);
fprintf('Relacion de amplificacion: %.2f\n', err_max/delta);
