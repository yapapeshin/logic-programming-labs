% Вспомогательный предикат: Base^Exp = Result
power(_, 0, 1).                          % Любое число в степени 0 равно 1
power(Base, Exp, Result) :-              % Шаг: если Exp > 0,
    Exp > 0,
    NewExp is Exp - 1,                   % уменьшаем показатель на 1
    power(Base, NewExp, SubResult),      % рекурсивно считаем Base^(Exp-1)
    Result is Base * SubResult.          % умножаем на Base

% Проверка неотрицательности степени
non_neg_power(Base, Exp, Result) :-
    integer(Base), integer(Exp),         % оба аргумента — целые
    Exp >= 0,                            % степень неотрицательная
    power(Base, Exp, Result).