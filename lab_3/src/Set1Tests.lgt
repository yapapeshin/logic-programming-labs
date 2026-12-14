:- object(tests).

    :- public(run/0).
    :- private(check/2).
    :- meta_predicate(check(*, 0)).

    run :-

	format('~nExercise 1~n', []),
        % Проверяем, что butsy — кошка существует
        check('ex1: cat(butsy)',       first::cat(butsy)),
        % Проверяем, что flash — собака существует
        check('ex1: dog(flash)',       first::dog(flash)),
        % Проверяем, что butsy НЕ является собакой
        check('ex1: \\+ dog(butsy)',   \+ first::dog(butsy)),
        % Проверяем, что flash НЕ является кошкой
        check('ex1: \\+ cat(flash)',   \+ first::cat(flash)),
        % Проверяем, что единственная кошка — это butsy
        check('ex1: cat/1 == [butsy]', (findall(X1, first::cat(X1), L1), L1 == [butsy])),
        % Проверяем, что единственная собака — это flash
        check('ex1: dog/1 == [flash]', (findall(X2, first::dog(X2), L2), L2 == [flash])),

	format('~nExercise 2~n', []),
        % Проверяем, что butsy распознаётся как животное
        check('ex2: animal(butsy)', second::animal(butsy)),
        % Проверяем, что flash распознаётся как животное
        check('ex2: animal(flash)', second::animal(flash)),
        % Проверяем, что множество животных ровно {butsy, flash}
        check('ex2: animal/1 == [butsy, flash]',
              (findall(X3, second::animal(X3), L3), msort(L3, S3), S3 == [butsy, flash])),
        % Проверяем, что cat/1 унаследован от first
        check('ex2: inherited cat(butsy)',  second::cat(butsy)),
        % Проверяем, что dog/1 унаследован от first
        check('ex2: inherited dog(flash)',  second::dog(flash)),

	format('~nExercise 3~n', []),
        % Проверяем, что cat/1 защищён: снаружи недоступен
        check('ex3: \\+ catch(third::cat(butsy), _, fail)',
              \+ catch(third::cat(butsy), _, fail)),
        % Проверяем, что dog/1 защищён: снаружи недоступен
        check('ex3: \\+ catch(third::dog(flash), _, fail)',
              \+ catch(third::dog(flash), _, fail)),

	format('~nExercise 4~n', []),
        % Проверяем, что animal/1 работает через ::dog (protected виден наследникам)
        check('ex4: animal(flash) via ::dog', fourth::animal(flash)),
        % Проверяем, что animal/1 работает через ::cat (protected виден наследникам)
        check('ex4: animal(butsy) via ::cat', fourth::animal(butsy)),
        % Проверяем, что множество животных ровно {butsy, flash}
        check('ex4: animal/1 == [butsy, flash]',
              (findall(X4, fourth::animal(X4), L4), msort(L4, S4), S4 == [butsy, flash])),
        % Проверяем, что dog/1 снаружи недоступен даже для fourth
        check('ex4: \\+ catch(fourth::dog(flash), _, fail)',
              \+ catch(fourth::dog(flash), _, fail)),
        % Проверяем, что cat/1 снаружи недоступен даже для fourth
        check('ex4: \\+ catch(fourth::cat(butsy), _, fail)',
              \+ catch(fourth::cat(butsy), _, fail)),

	format('~nExercise 5~n', []),
        % Проверяем, что pet/1 объявлен как публичный
        check('ex5: pet/1 is public',
              object_property(fifth, declares(pet/1, _))),
        % Проверяем, что horse/1 защищён: снаружи недоступен
        check('ex5: \\+ catch(fifth::horse(star), _, fail)',
              \+ catch(fifth::horse(star), _, fail)),
        % Проверяем, что horse/1 защищён: снаружи недоступен
        check('ex5: \\+ catch(fifth::horse(iron), _, fail)',
              \+ catch(fifth::horse(iron), _, fail)),
        % Проверяем, что лошадь star распознаётся как животное
        check('ex5: animal(star)', fifth::animal(star)),
        % Проверяем, что лошадь iron распознаётся как животное
        check('ex5: animal(iron)', fifth::animal(iron)),
        % Проверяем, что множество животных ровно {butsy, flash, iron, star}
        check('ex5: animal/1 == [butsy, flash, iron, star]',
              (findall(X5, fifth::animal(X5), L5), msort(L5, S5),
               S5 == [butsy, flash, iron, star])),
        % Проверяем, что множество питомцев (pet) ровно {butsy, flash}
        check('ex5: pet/1 == [butsy, flash]',
              (findall(X6, fifth::pet(X6), L6), msort(L6, S6),
               S6 == [butsy, flash])),

	format('~nExercise 6~n', []),
        % Проверяем, что Kate владеет кошкой butsy
        check('ex6: owner(kate, butsy)', sixth::owner(kate, butsy)),
        % Проверяем, что Kate владеет собакой flash
        check('ex6: owner(kate, flash)', sixth::owner(kate, flash)),
        % Проверяем, что Kate НЕ владеет лошадью star
        check('ex6: \\+ owner(kate, star)', \+ sixth::owner(kate, star)),
        % Проверяем, что Kate НЕ владеет лошадью iron
        check('ex6: \\+ owner(kate, iron)', \+ sixth::owner(kate, iron)),
        % Проверяем, что множество питомцев Kate ровно {butsy, flash}
        check('ex6: owner(kate, _) == [butsy, flash]',
              (findall(X7, sixth::owner(kate, X7), L7), msort(L7, S7),
               S7 == [butsy, flash])),
        % Проверяем, что Bob владеет лошадью star
        check('ex6: owner(bob, star)', sixth::owner(bob, star)),
        % Проверяем, что Bob НЕ владеет лошадью iron
        check('ex6: \\+ owner(bob, iron)', \+ sixth::owner(bob, iron)),
        % Проверяем, что Bob НЕ владеет кошкой butsy
        check('ex6: \\+ owner(bob, butsy)', \+ sixth::owner(bob, butsy)),
        % Проверяем, что Bob НЕ владеет собакой flash
        check('ex6: \\+ owner(bob, flash)', \+ sixth::owner(bob, flash)),
        % Проверяем, что множество владений Bob ровно {star}
        check('ex6: owner(bob, _) == [star]',
              (findall(X8, sixth::owner(bob, X8), L8), L8 == [star])),

	format('~nExercise 7~n', []),
        % Проверяем, что объект table_animal_printer существует
        check('ex7: table_animal_printer is object',
              current_object(table_animal_printer)),
        % Проверяем, что метод print/1 объявлен как публичный
        check('ex7: print/1 is public',
              object_property(table_animal_printer, declares(print/1, _))),
        % Проверяем, что вызов print(sixth) выполняется без ошибок
        check('ex7: print(sixth) succeeds',
              table_animal_printer::print(sixth)),
        % Проверяем, что owner/2 возвращает ожидаемые пары (владелец-животное)
        check('ex7: owner/2 returns expected pairs',
              (findall(O-A, sixth::owner(O, A), Pairs),
               sort(Pairs, Sorted),
               Sorted == [bob-star, kate-butsy, kate-flash])),

	format('~nExercise 8~n', []),
        % Проверяем, что объект dog_object существует
        check('ex8: dog_object is object', current_object(dog_object)),
        % Проверяем, что объект cat_object существует
        check('ex8: cat_object is object', current_object(cat_object)),
        % Проверяем, что say/1 у собаки защищён: снаружи недоступен
        check('ex8: \\+ catch(dog_object::say(_), _, fail)',
              \+ catch(dog_object::say(_), _, fail)),
        % Проверяем, что say/1 у кошки защищён: снаружи недоступен
        check('ex8: \\+ catch(cat_object::say(_), _, fail)',
              \+ catch(cat_object::say(_), _, fail)),
        % Проверяем, что собака печатает "wow!!!" с переводом строки
        check('ex8: dog says wow!!!',
              (with_output_to(string(S8a),
                              dog_object::say_something),
               S8a == "wow!!!\n")),
        % Проверяем, что кошка печатает "meow!!!" с переводом строки
        check('ex8: cat says meow!!!',
              (with_output_to(string(S8b),
                              cat_object::say_something),
               S8b == "meow!!!\n")),

	format('~nExercise 9~n', []),
        % Проверяем, что объект taylor существует
        check('ex9: taylor is object', current_object(taylor)),
        % Проверяем, что exp/3 объявлен как публичный
        check('ex9: exp/3 is public',
      		(object_property(taylor, declares(exp/3, Ps1)), memberchk(public, Ps1))),
        % Проверяем, что fact/2 объявлен как приватный
	check('ex9: fact/2 is private',
        	(object_property(taylor, declares(fact/2, Ps2)), memberchk(private, Ps2))),
        % Проверяем, что sqr/2 объявлен как приватный
	check('ex9: sqr/2 is private',
        	(object_property(taylor, declares(sqr/2, Ps3)), memberchk(private, Ps3))),
        % Проверяем, что факториал 0 равен 1
        check('ex9: fact(0) == 1',  (taylor<<fact(0, F0), F0 == 1)),
        % Проверяем, что факториал 1 равен 1
        check('ex9: fact(1) == 1',  (taylor<<fact(1, F1), F1 == 1)),
        % Проверяем, что факториал 5 равен 120
        check('ex9: fact(5) == 120', (taylor<<fact(5, F5), F5 == 120)),
        % Проверяем, что факториал 10 равен 3628800
        check('ex9: fact(10) == 3628800',
              (taylor<<fact(10, F10), F10 == 3628800)),
        % Проверяем, что квадрат 3 равен 9
        check('ex9: sqr(3) == 9', (taylor<<sqr(3, S9), S9 == 9)),
        % Проверяем, что квадрат 0 равен 0
        check('ex9: sqr(0) == 0', (taylor<<sqr(0, S9z), S9z == 0)),
        % Проверяем базовый случай: exp(_, 0) == 1.0
        check('ex9: exp(_, 0) == 1.0',
              (taylor::exp(5, 0, R0), R0 == 1.0)),
        % Проверяем exp(1, 1) = 1 + 1/1! = 2.0
        check('ex9: exp(1, 1) == 2.0',
              (taylor::exp(1, 1, R1), abs(R1 - 2.0) < 1.0e-9)),
        % Проверяем exp(1, 2) = 1 + 1 + 1/2 = 2.5
        check('ex9: exp(1, 2) == 2.5',
              (taylor::exp(1, 2, R2), abs(R2 - 2.5) < 1.0e-9)),
        % Проверяем exp(1, 3) = 1 + 1 + 1/2 + 1/6 ≈ 2.6667
        check('ex9: exp(1, 3) ~ 2.6667',
              (taylor::exp(1, 3, R3), abs(R3 - 8.0/3.0) < 1.0e-9)),
        % Проверяем приближение e^1 при 10 членах ряда
        check('ex9: exp(1, 10) ~ e',
              (taylor::exp(1, 10, R10), abs(R10 - 2.718281828459045) < 1.0e-6)),
        % Проверяем, что exp(0, N) всегда равно 1.0
        check('ex9: exp(0, 5) == 1.0',
              (taylor::exp(0, 5, Rz), abs(Rz - 1.0) < 1.0e-9)),

	format('~nExercise 10~n', []),
        % Проверяем, что t оценивается как t
        check('ex10: eval(t) == t', evaluator::eval(t, t)),
        % Проверяем, что f оценивается как f
        check('ex10: eval(f) == f', evaluator::eval(f, f)),
        % Проверяем отрицание: not(t) == f
        check('ex10: eval(not(t)) == f', evaluator::eval(not(t), f)),
        % Проверяем отрицание: not(f) == t
        check('ex10: eval(not(f)) == t', evaluator::eval(not(f), t)),
        % Проверяем двойное отрицание: not(not(t)) == t
        check('ex10: eval(not(not(t))) == t',
              evaluator::eval(not(not(t)), t)),
        % Проверяем and(t,t) == t
        check('ex10: eval(and(t,t)) == t', evaluator::eval(and(t, t), t)),
        % Проверяем and(t,f) == f
        check('ex10: eval(and(t,f)) == f', evaluator::eval(and(t, f), f)),
        % Проверяем and(f,t) == f
        check('ex10: eval(and(f,t)) == f', evaluator::eval(and(f, t), f)),
        % Проверяем and(f,f) == f
        check('ex10: eval(and(f,f)) == f', evaluator::eval(and(f, f), f)),
        % Проверяем or(t,t) == t
        check('ex10: eval(or(t,t)) == t', evaluator::eval(or(t, t), t)),
        % Проверяем or(t,f) == t
        check('ex10: eval(or(t,f)) == t', evaluator::eval(or(t, f), t)),
        % Проверяем or(f,t) == t
        check('ex10: eval(or(f,t)) == t', evaluator::eval(or(f, t), t)),
        % Проверяем or(f,f) == f
        check('ex10: eval(or(f,f)) == f', evaluator::eval(or(f, f), f)),
        % Проверяем сложное выражение: and(or(t,f), not(and(t,t))) == f
        check('ex10: eval(and(or(t,f), not(and(t,t)))) == f',
              evaluator::eval(and(or(t, f), not(and(t, t))), f)),
        % Проверяем сложное выражение: or(and(t,f), not(f)) == t
        check('ex10: eval(or(and(t,f), not(f))) == t',
              evaluator::eval(or(and(t, f), not(f)), t)),
        % Проверяем, что решение and(t,t) единственно
        check('ex10: eval(and(t,t), V) has unique solution',
              (findall(V, evaluator::eval(and(t, t), V), Vs),
               Vs == [t])),
        % Проверяем, что решение сложного выражения единственно
        check('ex10: eval(and(or(t,f), not(and(t,t))), V) unique',
              (findall(V, evaluator::eval(and(or(t,f), not(and(t,t))), V), Vs2),
               Vs2 == [f])),

	format('~nExercise 11~n', []),
        % Проверяем, что объект door_lock существует
        check('ex11: door_lock is object', current_object(door_lock)),
        % Проверяем, что объект my_door_lock существует
        check('ex11: my_door_lock is object', current_object(my_door_lock)),
        % Проверяем, что check/1 объявлен как публичный
        check('ex11: check/1 is public',
              (object_property(door_lock, declares(check/1, P11a)),
               memberchk(public, P11a))),
        % Проверяем, что password/1 объявлен как защищённый
        check('ex11: password/1 is protected',
              (object_property(door_lock, declares(password/1, P11b)),
               memberchk(protected, P11b))),
        % Проверяем, что password/1 снаружи недоступен у door_lock
        check('ex11: \\+ catch(door_lock::password(_), _, fail)',
              \+ catch(door_lock::password(_), _, fail)),
        % Проверяем, что password/1 снаружи недоступен у my_door_lock
        check('ex11: \\+ catch(my_door_lock::password(_), _, fail)',
              \+ catch(my_door_lock::password(_), _, fail)),
        % Проверяем, что базовый пароль 'admin' проходит проверку
        check('ex11: door_lock check(admin)',
              door_lock::check('admin')),
        % Проверяем, что базовый пароль '12345' проходит проверку
        check('ex11: door_lock check(12345)',
              door_lock::check('12345')),
        % Проверяем, что посторонний пароль 'wrong' не проходит
        check('ex11: \\+ door_lock check(wrong)',
              \+ door_lock::check('wrong')),
        % Проверяем, что посторонний пароль 'secret' не проходит
        check('ex11: \\+ door_lock check(secret)',
              \+ door_lock::check('secret')),
        % Проверяем, что унаследованный пароль 'admin' проходит в my_door_lock
        check('ex11: my_door_lock check(admin)',
              my_door_lock::check('admin')),
        % Проверяем, что унаследованный пароль '12345' проходит в my_door_lock
        check('ex11: my_door_lock check(12345)',
              my_door_lock::check('12345')),
        % Проверяем, что новый пароль 'unicode' проходит в my_door_lock
        check('ex11: my_door_lock check(unicode)',
              my_door_lock::check('unicode')),
        % Проверяем, что новый пароль 'start' проходит в my_door_lock
        check('ex11: my_door_lock check(start)',
              my_door_lock::check('start')),
        % Проверяем, что посторонний пароль 'wrong' не проходит в my_door_lock
        check('ex11: \\+ my_door_lock check(wrong)',
              \+ my_door_lock::check('wrong')),
        % Проверяем, что всего в my_door_lock ровно 4 уникальных пароля
        check('ex11: my_door_lock has 4 unique passwords',
              (findall(P11c, my_door_lock::check(P11c), L11),
               sort(L11, S11),
               S11 == ['12345', 'admin', 'start', 'unicode'])),
        % Проверяем, что всего в door_lock ровно 2 уникальных пароля
        check('ex11: door_lock has 2 unique passwords',
              (findall(P11d, door_lock::check(P11d), L11d),
               sort(L11d, S11d),
               S11d == ['12345', 'admin'])),

	format('~nExercise 12~n', []),
        % Проверяем, что объект animal_factory существует
        check('ex12: animal_factory is object',
              current_object(animal_factory)),
        % Проверяем, что create_cat/1 объявлен как публичный
        check('ex12: create_cat/1 is public',
              (object_property(animal_factory, declares(create_cat/1, P12a)),
               memberchk(public, P12a))),
        % Проверяем, что create_dog/1 объявлен как публичный
        check('ex12: create_dog/1 is public',
              (object_property(animal_factory, declares(create_dog/1, P12b)),
               memberchk(public, P12b))),
        % Проверяем, что list_animals/0 объявлен как публичный
        check('ex12: list_animals/0 is public',
              (object_property(animal_factory, declares(list_animals/0, P12c)),
               memberchk(public, P12c))),
        % Очищаем базу фактов перед тестами (изоляция от предыдущих прогонов)
        check('ex12: cleanup',
              (animal_factory << retractall(created_animal(_, _)))),
        % Проверяем, что изначально список животных пуст
        check('ex12: initially empty',
              (findall(T12a-N12a, animal_factory<<created_animal(T12a, N12a), L12a),
               L12a == [])),
        % Создаём кошку с именем butsy
        check('ex12: create_cat(butsy)',
              animal_factory::create_cat(butsy)),
        % Создаём собаку с именем flash
        check('ex12: create_dog(flash)',
              animal_factory::create_dog(flash)),
        % Проверяем, что кошка butsy сохранена в базе
        check('ex12: cat butsy stored',
              (animal_factory << created_animal(cat, butsy))),
        % Проверяем, что собака flash сохранена в базе
        check('ex12: dog flash stored',
              (animal_factory << created_animal(dog, flash))),
        % Проверяем, что в базе ровно 2 животных: cat-butsy и dog-flash
        check('ex12: list_animals would print 2 animals',
              (findall(T12d-N12d, animal_factory<<created_animal(T12d, N12d), L12d),
               msort(L12d, S12d),
               S12d == [cat-butsy, dog-flash])),
        % Создаём ещё одну кошку с именем murka
        check('ex12: create_cat(murka)',
              animal_factory::create_cat(murka)),
        % Проверяем, что теперь в базе 3 животных
        check('ex12: list_animals would print 3 animals',
              (findall(T12e-N12e, animal_factory<<created_animal(T12e, N12e), L12e),
               msort(L12e, S12e),
               S12e == [cat-butsy, cat-murka, dog-flash])),
        % Проверяем, что created_animal/2 приватный: снаружи недоступен
        check('ex12: \\+ catch(animal_factory::created_animal(_, _), _, fail)',
              \+ catch(animal_factory::created_animal(_, _), _, fail)).

    check(Label, Goal) :-
        (   catch(Goal, Error, (format('    ERROR ~w: ~w~n', [Label, Error]), fail)) ->
            format('    ok:   ~w~n', [Label])
        ;   format('    FAIL: ~w~n', [Label])
        ).

:- end_object.