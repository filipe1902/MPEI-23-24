function [Set, users] = createSet(data)
%   
%   This function processes a set of data passed in as argument
%
%   data : text file with the data of the movies
%
%   Set : cell array where each cell contains the list of movies IDs
%   The cell array is indexed by user ID
%   users : a list of unique user IDs

    udata = load(data); % loads the file that contains the data about movies

    % Extract only the first two columns (user ID & movie ID)
    u = udata(1:end,1:2); clear udata;
    
    % Make a vector with every unique user ID in the data
    users = unique(u(:,1));
    Nu= length(users);                          % number of users
    
    % Initialize the set of movies for each user
    Set = cell(Nu,1);
    
    for n = 1:Nu                                % for each user
        
        % extract the user in the current iteration 
        user = u(:,1) == users(n);
    
        % returns the indexes where the vector user equals 1
        % returns the row numbers in u where the user appears
        ind = find(user);
        
        % E guarda num array. Usa células porque utilizador tem um número
        % diferente de filmes. Se fossem iguais podia ser um array
        
        % For the current user (n), this appends the movies ID
        % corresponding to that user cell. The following operation
        % concatenates the set of list of movies for user (n) with the new
        % movie IDs
        Set{n} = [Set{n} u(ind,2)];
    end
end