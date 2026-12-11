% Сумма элементов списка
sum_list([], 0).                         % Пустой список — сумма 0
sum_list([Head|Tail], Sum) :-            % Первый элемент + сумма хвоста
    sum_list(Tail, TailSum),
    Sum is Head + TailSum.

% Среднее арифметическое
avg_elem(List, Avg) :-
    List \= [],                          % список не пустой (иначе деление на 0)
    sum_list(List, Sum),
    length(List, Count),                 % встроенный предикат
    Avg is Sum / Count.                  % деление