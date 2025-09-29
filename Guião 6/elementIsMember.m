function isMember = elementIsMember(BF, x, k)
%   This function checks if an element is member of a set
%   
%   BF - Bloom filter that receives the element
%   x - element being checked  
%   k - number of hash functions
%
%   isMember: boolean value that indicates if element belongs or not in the
%   set

    key = x;

    for i = 1 : k
        
        key = [key, num2str(i)];

        % use string2hash to get the hash
        hashValue = string2hash(key);

        % calculates de remainder of the division between the hash code and the
        % size of the hash table M, making sure that the results stay between
        % the interval of [1, length(BF)]
        index = mod(hashValue, length(BF)) + 1;

        if BF(index) == 0
            isMember = false;
            return;
        end
    end

    isMember = true;

end