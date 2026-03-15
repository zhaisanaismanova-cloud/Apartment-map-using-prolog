% Facts representing the apartment map

% Rooms
room(living_room).
room(kitchen).
room(bedroom).
room(bathroom).
room(corridor).

% Furniture and equipment
furniture(sofa).
furniture(table).
furniture(chair).
furniture(tv).
furniture(bed).
furniture(closet).
furniture(sink).
furniture(toilet).

% Spatial relationships
next_to(living_room, kitchen).
next_to(living_room, corridor).
next_to(kitchen, corridor).
next_to(bedroom, corridor).
next_to(bathroom, corridor).

% Navigation rules
can_move(X, Y) :- next_to(X, Y).
can_move(X, Y) :- next_to(Y, X).

% Recursive rule to find path between two rooms
path(X, Y, Path) :- path(X, Y, [X], Path).
path(X, X, _, [X]).
path(X, Y, Visited, [X|Path]) :-
    can_move(X, Z),
    \+ member(Z, Visited),
    path(Z, Y, [Z|Visited], Path).

% Dynamic elements
:- dynamic has_item/2.

% Example of dynamic facts
has_item(living_room, sofa).
has_item(living_room, tv).
has_item(bedroom, bed).
has_item(bedroom, closet).
has_item(bathroom, sink).
has_item(bathroom, toilet).

% Predicate to check if an item is in a room
item_in_room(Item, Room) :- has_item(Room, Item).

% Predicate to move an item from one room to another
move_item(Item, From, To) :-
    retract(has_item(From, Item)),
    assertz(has_item(To, Item)).

% Predicate to add a new item to a room
add_item(Item, Room) :- assertz(has_item(Room, Item)).

% Predicate to remove an item from a room
remove_item(Item, Room) :- retract(has_item(Room, Item)).

% Example navigation task
navigation_task :-
    writeln('You are currently in the corridor.'),
    writeln('Where do you want to go?'),
    read(Room),
    (room(Room) ->
        writeln('Navigating...'),
        path(corridor, Room, Path),
        print_path(Path)
    ;
        writeln('Invalid room.')
    ).

% Predicate to print the path
print_path([]).
print_path([Room|Path]) :-
    write(Room),
    write(' -> '),
    print_path(Path).
