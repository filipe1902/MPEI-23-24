function signatures = getMinhashSignatures(Set, Nt, k, R,p)
%       This function gets minhash signatures for a given set
%
%       Inputs:
%       - Set : cell array with the elements of the document
%       - Nt : number of sets in the document
%       - k : number of hash functions
%       - R : matrix where each line represents a different hash function
%       - p : a prime number used has divisor in the mod operation
%
%       Output: the signatures of the given set

    % initialize te signatures array with k lines and Nt collumns
    signatures = zeros(k , Nt);

    for hf = 1:k                        % for each hash function
    
        for C = 1:Nt                    % for each Set

            curr_Set = Set{C};          % get current set

            % initialize the hash codes for the entire set
            hash_codes = zeros(1, length(curr_Set));
    
            for x = 1:length(curr_Set)  % for each shingle
                
                element = curr_Set{x};  % get the current single
                
                % make an hash code for the current shingle
                hash_codes(x) = hash_function_shingles(element, hf, R, p);
    
            end
            
            minhash = min(hash_codes);  % do the minimum of the hash codes
            signatures(hf,C) = minhash; % stores the signatures
        end
    end
    
        
