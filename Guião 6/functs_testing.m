k = 3;
n = 100;

BF = initializeBloomFilters(n)

U1 = key_gen(1000,3,10,['a':'z' 'A':'Z']);

for i = 1:length(U1)
    BF = insertElement(U1{i}, BF,k);
end

%for i = 1:length(U1) 
%    isMember = elementIsMember(U1{i}, BF,k);
%   
%    if isMember == false
%        false_negatives = false_negatives + 1;
%    end
%end
%false_negatives


%U2 = key_gen(1000,3,10,['a':'z' 'A':'Z']);

%for i = 1:length(U2)
%    BF = insertElement(U2{i}, BF,k);
%end

%for i = 1:length(U2) 
%    isMember = elementIsMember(U2{i}, BF,k);
   
%    if isMember == true
%        false_positives = false_positives + 1;
%   end
%end
%false_positives