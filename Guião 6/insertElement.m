function BF = insertElement(BF, x, k)
    %   this function is responsible for inserting elements into the filter
    %   
    %   BF - Bloom filter that receives the element
    %   x - element being checked  
    %   k - number of hash functions

    key = x;

    for i = 1 : k            % for each hash functions
        
	    key = [key, num2str(i)];

        % use string2hash to get the hash
        hashValue = string2hash(key);

        % calculates de remainder of the division between the hash code and the
        % size of the hash table M, making sure that the results stay between
        % the interval of [1, length(BF)]
        index = mod(hashValue, length(BF)) + 1;
        
        % defines the bit corresponding to the value
        BF(index) = 1;
    end
end