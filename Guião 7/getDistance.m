function J = getDistance(Set,Nu)
    %   
    %   

    % Calcula a distância de Jaccard entre todos os pares pela definição.
    
    J = zeros(Nu); % array para guardar distâncias
    h = waitbar(0,'Calculating');

    for n1= 1:Nu
        
        for n2= n1+1:Nu
            
            C1 = Set{n1};
            C2 = Set{n2};
    
            intersection = intersect(C1,C2);
            un = union(C1,C2);
    
            nI = length(intersection);
            nU = length(un);
    
            simil_jaccard = nI / nU;
            dist_jaccard = 1 - simil_jaccard;
    
            J(n1,n2) = dist_jaccard;
        end
    end

