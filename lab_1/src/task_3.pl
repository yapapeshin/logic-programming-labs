parent('Ivan', 'Peter').   % Иван - отец Петра
parent('Maria', 'Peter').  % Мария - мать Петра
parent('Ivan', 'Anna').    % Иван - отец Анны
parent('Maria', 'Anna').   % Мария - мать Анны

male('Ivan').
male('Peter').
female('Maria').
female('Anna').

% Определения отношений

man(X) :- male(X).
woman(X) :- female(X).

father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).