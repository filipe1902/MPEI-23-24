function probSimulacao = moedas(k, n, N, p)
% Moedas- Calcular a probabilidade de k caras em n lançamentos
%         k - quantidade de caras pretendidas
%         n - n de lancamentos
%         N - numero de experiencias
%         p - probabilidade de obter cara
% saida:
%         probSimulacao - estimativa da probabilidade por exp
%         AT, 19 set 2024

lancamentos = rand(n,N) > p;
sucessos = sum(lancamentos) == k;
probSimulacao = sum(sucessos)/N;

end

