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

% prelacion_total(A, B): A prela a B directo, o prela a X y desde X se llega a B.
prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, X),
    prelacion_total(X, B).

% cadena(A, B, C): armo el camino al reves y despues lo volteo.
cadena(A, B, C) :-
    armar(A, B, [A], R),
    reverse(R, C).

% armar(A, B, R, S): R es lo que llevo al reves hasta A, S es el camino completo.
armar(A, A, R, R).
armar(A, B, R, S) :-
    prela(A, X),
    armar(X, B, [X|R], S).

% no_miembro(+X, +Lista)

% cadena_segura(+A, ?B, ?Camino)
