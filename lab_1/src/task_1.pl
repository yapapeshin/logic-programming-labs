is_dog('Flash').
is_dog('Rover').
is_cat('Bootsie').
is_horse('Star').

is_black('Flash').
is_brown('Bootsie').
is_red('Rover').
is_white('Star').

is_pet(X) :- is_dog(X).
is_pet(X) :- is_cat(X).
is_animal(X) :- is_pet(X).
is_animal(X) :- is_horse(X).

owns('Tom', X) :- is_dog(X), not(is_black(X)).

owns('Kate', X) :- is_horse(X).
owns('Kate', X) :- is_black(X).