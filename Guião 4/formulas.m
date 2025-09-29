%% formulas

%% distribuição binomial
% nchoosek(n, k) * p^k * (1 - p)^(n - k)

%% lei de poisson
% ((lambda^k)/factorial(k))*exp(-lambda);

%% Funçao distribuicao acumulada
%Fx = cumsum(px); % onde px é o espaço de amostragem

%% Valor esperado
%Ex = sum(Sx .* Px) ou Sx * Px

%% Variância
% VarX = sum(Px .* (Sx - Ex).^2)
% ou
% Ex2 = Sx.^2 * Px ---- E[X^2]
% VarX = Ex2 - Ex^2

%% Desvio padrão
% DesvX = sqrt(VarX)

%% Correlação
%CorrXY = sum(sum(vals_XY .* vals))

%% Covariancia
%CovXY = EXY - Ex * Ey

%% Coeficiente de correlação 
% coef_correl = CovXY / (dpX * dpY);

%% Independencia
% XY são independentes se e só se Pxy = Px * Py
