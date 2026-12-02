% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Victor Hernandez
%  Carnet: 20-10349
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Verdadero si Comprimida es la codificación por longitud de corridas de Lista,
% reemplazando cada corrida de elementos iguales consecutivos por Elem-Cant.
comprimir([], []).
comprimir([X | Xs], Comprimida) :-
    comprimir_aux(X, 1, Xs, Comprimida).

% comprimir_aux(+Elem, +Cant, +Resto, ?Comprimida)
% Verdadero si Comprimida resulta de acumular Cant ocurrencias consecutivas de
% Elem seguidas de la compresión de Resto.
comprimir_aux(X, N, [], [X-N]).
comprimir_aux(X, N, [Y | Ys], Comprimida) :-
    X == Y,
    N1 is N + 1,
    comprimir_aux(X, N1, Ys, Comprimida).
comprimir_aux(X, N, [Y | Ys], [X-N | Resto]) :-
    X \== Y,
    comprimir_aux(Y, 1, Ys, Resto).

% expandir(+Comprimida, ?Lista)
% Verdadero si Lista es la expansión de Comprimida, donde cada par Elem-Cant
% con Cant > 0 produce Cant copias consecutivas de Elem.
expandir([], []).
expandir([X-N | Resto], Lista) :-
    N > 0,
    repetir(X, N, Prefijo),
    expandir(Resto, Sufijo),
    append(Prefijo, Sufijo, Lista).

% repetir(+Elem, +Cant, ?Lista)
% Verdadero si Lista contiene exactamente Cant copias del elemento Elem.
repetir(_, 0, []).
repetir(X, N, [X | Resto]) :-
    N > 0,
    N1 is N - 1,
    repetir(X, N1, Resto).