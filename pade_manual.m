function [p, q] = pade_manual(a, m, n)
    % Entrada: 
    % a: Coeficientes de Taylor [a0, a1, a2, ... am+n]
    % m, n: Grados del numerador y denominador
    
    % 1. Construir la matriz para hallar los coeficientes q (denominador)
    % El sistema es: sum_{j=1}^n a_{m+k-j} * q_j = -a_{m+k} para k=1..n
    C = zeros(n, n);
    rhs = zeros(n, 1);
    
    for k = 1:n
        for j = 1:n
            index = m + k - j + 1; % +1 por indexación en MATLAB
            if index > 0
                C(k, j) = a(index);
            end
        end
        rhs(k) = -a(m + k + 1);
    end
    
    % Resolver para q (q0 es siempre 1)
    q_vals = C \ rhs;
    q = [1; q_vals];
    
    % 2. Construir los coeficientes p (numerador)
    % p_k = sum_{j=0}^k a_{k-j} * q_j
    p = zeros(m + 1, 1);
    for k = 0:m
        for j = 0:min(k, n)
            p(k + 1) = p(k + 1) + a(k - j + 1) * q(j + 1);
        end
    end
end