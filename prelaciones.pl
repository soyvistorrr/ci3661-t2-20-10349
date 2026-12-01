% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Victor Hernandez
%  Carnet: 20-10349
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)
% Verdadero si la materia A prela directa o indirectamente a la materia B
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, Z),
    prelacion_total(Z, B).

% cadena(?A, ?B, ?Camino)
% Verdadero si Camino es una lista de materias desde A hasta B donde
% cada materia prela directamente a la siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, Z),
    cadena(Z, B, Resto).

% no_miembro(+X, +Lista)
% Verdadero si el atomo X no aparece en la lista de atomos Lista
no_miembro(_, []).
no_miembro(X, [Cabeza | Cola]) :-
    X \== Cabeza,
    no_miembro(X, Cola).

% cadena_segura(+A, ?B, ?Camino)
% Verdadero si Camino es una cadena de prelaciones de A hasta B sin materias
% repetidas, garantizando terminación incluso si existen ciclos en prela/2.
cadena_segura(A, B, Camino) :-
    cadena_segura_aux(A, B, [A], Camino).

% cadena_segura_aux(+Actual, ?Destino, +Visitadas, ?Camino)
% Verdadero si Camino es una cadena simple desde Actual hasta Destino que no
% pasa por ninguna materia de la lista Visitadas.
cadena_segura_aux(A, B, Visitadas, [A, B]) :-
    prela(A, B),
    no_miembro(B, Visitadas).
cadena_segura_aux(A, B, Visitadas, [A | Resto]) :-
    prela(A, Z),
    no_miembro(Z, Visitadas),
    cadena_segura_aux(Z, B, [Z | Visitadas], Resto).
