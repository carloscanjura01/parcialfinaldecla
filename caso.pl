% Predicado principal para iniciar la calculadora
calculadora :-
    writeln('--- Calculadora Prolog ---'),
    leer_y_calcular.


leer_y_calcular :-
    write('Introduce la operacion (ej: 5 + 3, 10 / 2): '),
    read_line_to_codes(user_input, Codes),
    string_to_atom(Codes, Linea),
    
    (   catch(atom_to_term(Linea, Termino, _), Error, true),
        var(Error)
    ->  
        (   es_operacion(Termino, Resultado)
        ->  format('Resultado: ~w~n', [Resultado])
        ;   writeln('Error: Operacion o formato no soportado (ej: 5 + 3).')
        )
    ;   
        writeln('Error: Entrada invalida. Asegurate de usar el formato correcto.')
    ).


es_operacion(X + Y, R) :- R is X + Y.
es_operacion(X - Y, R) :- R is X - Y.
es_operacion(X * Y, R) :- R is X * Y.
es_operacion(X / Y, R) :- Y =\= 0, R is X / Y.
es_operacion(X / Y, R) :- Y =:= 0, throw(division_por_cero), R = error_division_por_cero. % Manejo de división por cero

