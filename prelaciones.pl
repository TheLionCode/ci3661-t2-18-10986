% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Gabriel Carballo
%  Carnet: 18-10986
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

% prelacion_total(?A, ?B): A prela a B directa o indirectamente.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, Intermedia),
    prelacion_total(Intermedia, B).

% cadena(?A, ?B, ?Camino): Camino empieza en A, termina en B y cada materia prela a la siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A|Resto]) :-
    prela(A, Siguiente),
    cadena(Siguiente, B, Resto).

% no_miembro(+X, +Lista): el átomo X no es elemento de la lista de átomos Lista.
no_miembro(_, []).
no_miembro(X, [Cabeza|Resto]) :-
    X \== Cabeza,
    no_miembro(X, Resto).

% cadena_segura(+A, ?B, ?Camino): Camino es una cadena de A a B que no repite materias.
cadena_segura(A, B, Camino) :-
    camino_seguro(A, B, [A], Camino).

% camino_seguro(+Actual, +Meta, +Visitados, ?Camino): Camino va de Actual a Meta sin repetir materias. Visitados ya incluye a Actual.
camino_seguro(Actual, Meta, Visitados, [Actual, Meta]) :-
    prela(Actual, Meta),
    no_miembro(Meta, Visitados).
camino_seguro(Actual, Meta, Visitados, [Actual|Resto]) :-
    prela(Actual, Siguiente),
    no_miembro(Siguiente, Visitados),
    camino_seguro(Siguiente, Meta, [Siguiente|Visitados], Resto).
