% Удалить все вхождения X из списка
remove_all(_, [], []).                                   
remove_all(X, [X|Tail], Result) :-                       
    remove_all(X, Tail, Result).
remove_all(X, [Head|Tail], [Head|Result]) :-             
    Head \= X,
    remove_all(X, Tail, Result).

% Удалить дубликаты, сохранив порядок
del_rep([], []).                                         
del_rep([Head|Tail], [Head|Result]) :-
    remove_all(Head, Tail, CleanedTail),
    del_rep(CleanedTail, Result).