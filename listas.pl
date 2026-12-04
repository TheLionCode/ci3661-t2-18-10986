% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Gabriel Carballo
%  Carnet: 18-10986
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida): Comprimida junta cada racha de elementos iguales consecutivos de Lista en un par Elemento-Cantidad.
comprimir([], []).
comprimir([Elemento|Resto], [Elemento-Cantidad|Comprimido]) :-
    racha(Elemento, Resto, 1, Cantidad, Siguiente),
    comprimir(Siguiente, Comprimido).

% racha(+Elemento, +Lista, +Llevo, ?Cantidad, ?Siguiente): Cantidad es Llevo más los Elemento seguidos al inicio de Lista, y Siguiente es lo que queda después.
racha(Elemento, [Elemento|Resto], Llevo, Cantidad, Siguiente) :-
    Nuevo is Llevo + 1,
    racha(Elemento, Resto, Nuevo, Cantidad, Siguiente).
racha(Elemento, [Otro|Resto], Cantidad, Cantidad, [Otro|Resto]) :-
    Elemento \== Otro.
racha(_, [], Cantidad, Cantidad, []).

% expandir(+Comprimida, ?Lista): Lista repite cada elemento de Comprimida tantas veces como dice su cantidad, y esa cantidad es mayor que 0.
expandir([], []).
expandir([Elemento-Cantidad|RestoC], Lista) :-
    Cantidad > 0,
    copias(Elemento, Cantidad, Trozo),
    expandir(RestoC, RestoL),
    append(Trozo, RestoL, Lista).

% copias(+Elemento, +Cantidad, ?Trozo): Trozo tiene Cantidad apariciones de Elemento, con Cantidad mayor que 0.
copias(Elemento, 1, [Elemento]).
copias(Elemento, Cantidad, [Elemento|Resto]) :-
    Cantidad > 1,
    Anterior is Cantidad - 1,
    copias(Elemento, Anterior, Resto).
