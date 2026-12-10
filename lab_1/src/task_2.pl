% Факты о животных: имя, вид, цвет
animal('Bootsie', cat, brown).
animal('Corny', cat, black).
animal('Macavity', cat, red).
animal('Flash', dog, spotted).
animal('Rover', dog, red).
animal('Spot', dog, white).

% Факт о родословной
has_pedigree('Bootsie').
has_pedigree('Corny').
has_pedigree('Macavity').
has_pedigree('Flash').
has_pedigree('Rover').

% Владельцы
owns('Tom', X) :- animal(X, _, Color), (Color = black ; Color = brown).
owns('Kate', X) :- animal(X, dog, Color), Color \= white, not(owns('Tom', X)).
owns('Alan', 'Macavity') :- not(owns('Kate', 'Bootsie')), not(has_pedigree('Spot')).

% Не имеет владельца
has_no_owner(X) :- animal(X, _, _), not(owns(_, X)).