% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Gabriel Carballo
%  Carnet: 18-10986
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o más.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% profesor_de(P, E): P dicta una materia que E cursa.
profesor_de(P, E) :-
    dicta(P, M),
    cursa(E, M).

% aprobado(E, M): E tiene en M una nota mayor que 50.
aprobado(E, M) :-
    nota(E, M, N),
    N > 50.

% aplazado(E): E tiene alguna nota menor que 50.
aplazado(E) :-
    nota(E, _, N),
    N < 50.

% aprobo_todas(E, Ms): si no queda ninguna materia, listo; si no, aprueba la primera y sigue.
aprobo_todas(_, []).
aprobo_todas(E, [M|R]) :-
    aprobado(E, M),
    aprobo_todas(E, R).

% puede_inscribir(E, M): M tiene requisitos y E aprobo todos.
puede_inscribir(E, M) :-
    requisitos(M, L),
    aprobo_todas(E, L).

% companeros(?E1, ?E2)
