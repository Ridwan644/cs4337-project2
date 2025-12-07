% CS4337 Project 2 - Maze Solver
% Author: Ridwan Galib
% Date: December 6, 2025

% Main predicate (incomplete for now)
find_exit(Maze, _Actions) :-
    validate_maze(Maze).

% validate_maze(+Maze)
% Checks if maze has exactly 1 start and at least 1 exit
validate_maze(Maze) :-
    Maze \= [],
    Maze = [FirstRow|_],
    FirstRow \= [],
    count_cells(Maze, s, StartCount),
    count_cells(Maze, e, ExitCount),
    StartCount =:= 1,
    ExitCount >= 1.

% count_cells(+Maze, +Cell, -Count)
count_cells([], _, 0).
count_cells([Row|Rest], Cell, Count) :-
    count_in_row(Row, Cell, RowCount),
    count_cells(Rest, Cell, RestCount),
    Count is RowCount + RestCount.

% count_in_row(+Row, +Cell, -Count)
count_in_row([], _, 0).
count_in_row([Cell|Rest], Cell, Count) :-
    !,
    count_in_row(Rest, Cell, RestCount),
    Count is RestCount + 1.
count_in_row([_|Rest], Cell, Count) :-
    count_in_row(Rest, Cell, Count).