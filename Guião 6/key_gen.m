function keys = key_gen(N,imin,imax,chars,probs)
    %   Inputs :
    %   N : number of keys to generate
    %   imin : minimum length of the keys
    %   imax : maximum length of the keys 
    %   chars : vector with the characters to be used in the keys
    %   (optional) probs : vector with the probabilities for each character
    %
    %   Outputs:
    %   keys : is a cell array with the generated keys
    
    keys = cell(1,N);           % initializes keys

    if nargin < 5                   % if probabilities of chars is not passed 

        for i = 1:N                 % for each key to generate
    
            % generate a random length for the key
            key_length = randi([imin,imax]);        
            
            % generate a vector with random indexes from the chars vector with
            % the length of the key - randi(values, lines, columns)
            chars_index = randi(length(chars), 1, key_length);      
            
            % makes a vector with the characters from char where each element
            % corresponds to the specified index in chars_index
            key = chars(chars_index);
        
            keys{i} = key;          % store in the corresponding index
        end

        return;
    end 
    
    cumsum_probs = cumsum(probs);   % vector of the cumulative sum of probs

    for i = 1:N                     % for each key
        
        key_length = randi([imin,imax]);        % generate a random length
        chars_index = zeros(1,key_length);      % initialize the indexes to get chars

        % generate random probabilities between 0-1 to get indixes of chars
        rands = rand(1,key_length);             

        for k = 1:key_length                    % for each char 
           
            % get the random probability in the same index as the char
            curr_prob = rands(k);              
            
            % for each value below the probability:
            % sum 1 and increment a value at the end because vector starts
            % at 1 to get the right index
            idx = sum(cumsum_probs <= curr_prob) + 1;

            chars_index(k) = idx;           % store the index 
        end

       keys{i} = chars(chars_index);        % store the key
    end
end