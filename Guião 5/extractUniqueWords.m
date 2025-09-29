function uniqueWords = extractUniqueWords(data)
    %   This function extracts the unique words in a cell array with
    %   phrases
    %   
    %   data : cell array with the data
    %
    %   uniqueWords : vector with the unique words of the data
    
    allWords = [];                      % array to store every word

    for idx = 1:length(data)            % for each phrase on data
        phrase = data{idx};             % stores the current phrase 
        
        words = split(phrase);          % vector w/the split the phrase
        
        for idx1 = 1:length(words)      % for each word
            word = words(idx1);         % store the current word
            allWords = [allWords word]; % concatenate the word to the array
        end
    end

    uniqueWords = unique(allWords);     % get unique words
end