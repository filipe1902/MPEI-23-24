function [Set, Nt] = createSetString(data, kshingle)
%       This function creates a set with the string data passed in
%   
%       Inputs:
%       - data : string
%       - kshingle : size of each shingle
%
%       Outputs:
%       - Set : the set with string shingles 
%       - Nt : number of sets
    
    Nt = length(data);                  % number of movie titles
    Set = cell(Nt,1);                   % initialize the set
    
    for movieIdx = 1:Nt                 % for each movie
    
         title = data{movieIdx};        % Get the current movie title

        % ensure we can form shingles of the given size
        if length(title) < kshingle
            Set{movieIdx} = {};         % No shingles possible for short titles
            continue;
        end

        % get the number of shingles of the current movie
        % ensure it does not make the shingle with the last two chars
        num_shingles = length(title) - kshingle + 1;

        % initialize the cell array of shingles for each title
        shingles_for_title = cell(1, num_shingles);
        
        for shingleIdx = 1:num_shingles % for each shingle
             
            % extract current shingle
            % goes from current index to current index + (ks - 1)
            shingle = title(shingleIdx:shingleIdx + kshingle - 1);

            % stores the shingles in the current index
            shingles_for_title{shingleIdx} = shingle;
    
        end
    
        % stores all the shingles
        Set{movieIdx} = shingles_for_title;
    end
end