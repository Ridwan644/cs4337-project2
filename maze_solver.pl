:- use_module(library(lists)).
% CS4337 Project 2 - Maze Solver
% Author: Ridwan Galib
% Date: December 2025
% ==============================================================================
% This program solves mazes using depth-first search with backtracking.
% The main predicate find_exit/2 takes a maze and returns a list of actions
% that lead from the start position to any exit position.

% MAIN PREDICATE
% find_exit(+Maze, ?Actions)
% Solves a maze by finding a path from start to exit.
%
% Parameters:
%   Maze - List of rows, where each row is a list of cells (f, w, s, e)
%   Actions - List of directional moves (up, down, left, right)
%
% The predicate works in two modes:
%   1. Generate mode: Actions unbound - finds and returns a solution
%   2. Verify mode: Actions bound - checks if given actions solve the maze
%
% Example:
%   ?- simple_map(M), find_exit(M, A).
%   A = [right, right].
find_exit(Maze, Actions) :-
    validate_maze(Maze),
    find_start(Maze, StartRow, StartCol),
    solve_maze(Maze, StartRow, StartCol, [], Actions).

% validate_maze(+Maze)
% Validates that the maze structure is legal:
%   - Maze is not empty
%   - First row is not empty
%   - Has exactly one start cell (s)
%   - Has at least one exit cell (e)
validate_maze(Maze) :-
    Maze \= [],
    Maze = [FirstRow|_],
    FirstRow \= [],
    count_cells(Maze, s, StartCount),
    count_cells(Maze, e, ExitCount),
    StartCount =:= 1,
    ExitCount >= 1.

% count_cells(+Maze, +Cell, -Count)
% Counts the total number of cells of a specific type in the entire maze.
% Uses recursion to sum counts from each row.count_cells([], _, 0).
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

% SESSION 2: FINDING START POSITION
% find_start(+Maze, -Row, -Col)
% Finds the coordinates of the start cell 's' in the maze.
% Row and Col are 0-indexed (Row 0 is top, Col 0 is left).
%
% Example:
%   Maze = [[w, s, w], [f, f, e]]
%   find_start(Maze, R, C) → R = 0, C = 1
find_start(Maze, Row, Col) :-
    find_start_helper(Maze, 0, Row, Col).

% find_start_helper(+Maze, +CurrentRow, -Row, -Col)
% Recursive helper that tracks which row index we're examining
% CurrentRow keeps track of the current row number as we recurse
find_start_helper([CurrentRow|_], RowIndex, RowIndex, Col) :-
    find_in_row(CurrentRow, s, 0, Col),
    !.  % Cut - stop once we find the start
find_start_helper([_|Rest], RowIndex, Row, Col) :-
    NextIndex is RowIndex + 1,
    find_start_helper(Rest, NextIndex, Row, Col).

% find_in_row(+Row, +Cell, +CurrentCol, -Col)
% Finds the column index of a specific cell in a row
% CurrentCol tracks the column index as we recurse through the row
%
% Example:
%   find_in_row([w, s, f], s, 0, Col) → Col = 1
find_in_row([s|_], s, ColIndex, ColIndex) :- !.
find_in_row([_|Rest], Cell, ColIndex, Col) :-
    NextIndex is ColIndex + 1,
    find_in_row(Rest, Cell, NextIndex, Col).

% get_cell(+Maze, +Row, +Col, -Cell)
% Retrieves the cell value at the specified coordinates
% Uses nth0/3 for 0-indexed list access
%
% Example:
%   Maze = [[w, s, w], [f, f, e]]
%   get_cell(Maze, 0, 1, Cell) → Cell = s
%   get_cell(Maze, 1, 2, Cell) → Cell = e
get_cell(Maze, Row, Col, Cell) :-
    nth0(Row, Maze, RowList),      % Get the row at index Row
    nth0(Col, RowList, Cell).       % Get the cell at index Col in that row

% valid_position(+Maze, +Row, +Col)
% Checks if the given coordinates are within the maze boundaries
% Succeeds if position is valid, fails otherwise

valid_position(Maze, Row, Col) :-
    Row >= 0,                       % Row must be non-negative
    Col >= 0,                       % Col must be non-negative
    length(Maze, NumRows),          % Get total number of rows
    Row < NumRows,                  % Row must be less than total rows
    nth0(Row, Maze, RowList),       % Get the specific row
    length(RowList, NumCols),       % Get number of columns in that row
    Col < NumCols.                  % Col must be less than total columns


% Directions: up, down, left, right
try_move(Maze, Row, Col, up, NewRow, Col) :-
    NewRow is Row - 1,
    valid_move(Maze, NewRow, Col).

try_move(Maze, Row, Col, down, NewRow, Col) :-
    NewRow is Row + 1,
    valid_move(Maze, NewRow, Col).

try_move(Maze, Row, Col, left, Row, NewCol) :-
    NewCol is Col - 1,
    valid_move(Maze, Row, NewCol).

try_move(Maze, Row, Col, right, Row, NewCol) :-
    NewCol is Col + 1,
    valid_move(Maze, Row, NewCol).

% valid_move(+Maze, +Row, +Col)
% Checks if a move to the given position is valid
% A move is valid if:
%   1. The position is within maze bounds
%   2. The cell is not a wall (w)
valid_move(Maze, Row, Col) :-
    valid_position(Maze, Row, Col),
    get_cell(Maze, Row, Col, Cell),
    Cell \= w.
% Base case: Current cell is an exit - we're done!
solve_maze(Maze, Row, Col, _, []) :-
    get_cell(Maze, Row, Col, e),
    !.

% Recursive case: Current cell is start or floor, try to find path
solve_maze(Maze, Row, Col, Visited, Actions) :-
    get_cell(Maze, Row, Col, Cell),
    (Cell = s ; Cell = f),              % Must be on start or floor
    \+ member((Row, Col), Visited),     % Haven't visited this cell yet
    try_moves(Maze, Row, Col, [(Row, Col)|Visited], Actions).

% try_moves(+Maze, +Row, +Col, +Visited, -Actions)
% Tries to move in each direction and recursively solve from new position
% Prolog's backtracking automatically tries all directions
%
% Try moving UP
try_moves(Maze, Row, Col, Visited, [up|Rest]) :-
    try_move(Maze, Row, Col, up, NewRow, NewCol),
    solve_maze(Maze, NewRow, NewCol, Visited, Rest).

% Try moving DOWN
try_moves(Maze, Row, Col, Visited, [down|Rest]) :-
    try_move(Maze, Row, Col, down, NewRow, NewCol),
    solve_maze(Maze, NewRow, NewCol, Visited, Rest).

% Try moving LEFT
try_moves(Maze, Row, Col, Visited, [left|Rest]) :-
    try_move(Maze, Row, Col, left, NewRow, NewCol),
    solve_maze(Maze, NewRow, NewCol, Visited, Rest).

% Try moving RIGHT
try_moves(Maze, Row, Col, Visited, [right|Rest]) :-
    try_move(Maze, Row, Col, right, NewRow, NewCol),
    solve_maze(Maze, NewRow, NewCol, Visited, Rest).