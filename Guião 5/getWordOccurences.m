function wordMatrix = getWordOccurences(data, uniqueWords)
    %   This function returns a matrix with the occurences of each word
    %   in each phrase
    %
    %   data : cell array with the data
    %   uniqueWords: vector with the unique words of the data
    %
    %   wordMatrix : matrix with the occurences of the data

    numDocs = length(data);             % number of docs in data 
    numWords = length(uniqueWords);     % number of unique words

    wordMatrix = zeros(numDocs, numWords);   % initialize matrix

    for idx1 = 1:numDocs                    % for each doc
    
        doc = data{idx1};                   % get the current doc
        words = split(doc);                 % get words from current doc

        for idx2 = 1:numWords               % for each word
            
            word = uniqueWords{idx2};       % current word 

            % count the number of times the current word appears in the doc
            occurences = sum (words == word);

            wordMatrix(idx1,idx2) = occurences; % store the value in the matrix
        end
    end
end