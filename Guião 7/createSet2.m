function [Set, Nt, movie_names] = createSet2(data, kshingle)
%       This function creates a set with the document of data passed in
%   
%       Inputs:
%       - data : text document with the data
%       - kshingle : size of each shingle
%
%       Outputs:
%       - Set : the set with data shingles
%       - Nt : number of sets
%       - movie_names : vector with the names of the movies


    % extract the file as a cell array
    dic2 = readcell(data, 'Delimiter', '\t');       

    movie_names = dic2(:,1);            % extract the movie name

    Nt = length(movie_names);           % number of movie titles
    
    Set = cell(Nt,1);                   % initialize the set
    
    for movieIdx = 1:Nt                 % for each movie
        
        title = movie_names{movieIdx};  % store the current movie title
    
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