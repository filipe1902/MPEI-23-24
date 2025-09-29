function J = getMinhashDistance(Set, Nu, k)
    % calcula estimativa da distancia usando minhash

    J = zeros(Nu);
    signatures = zeros(k , Nu);

    % calcular matriz assinaturas
    for hf = 1:k

        for C = 1:Nu
            
            set = Set{C};
            hash_codes = zeros(1, length(set));

            for x = 1:length(set)
                
                element = set{x};
                hash_codes(x) = hash_function(element);   

            end
            
            % faz o minimo
            minhash = min(hash_codes); 
            signatures(hf,C) = minhash;
        end
    end

        
    for n1= 1:Nu
        
        for n2= n1+1:Nu
            
            signature1 = signatures(:,n1);
            signature2 = signatures(:,n2);

            simil_jaccard = sum(signature1 == signature2) / k;
            dist_jaccard = 1 - simil_jaccard;
    
            J(n1,n2) = dist_jaccard;
        end
    end