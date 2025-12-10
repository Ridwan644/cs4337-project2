# CS4337 Project 2 - Prolog Maze Solver

**Author:** Ridwan Galib
**Date:** December 2025
**Course:** CS4337 - Programming Language Paradigms

## Project Overview
This project implements a maze solver in Prolog using **Depth-First Search (DFS)** with backtracking. The main predicate, `find_exit/2`, solves mazes represented as 2D lists and returns the list of actions required to get from the start cell ('s') to an exit cell ('e').

The solver is designed to work in two modes:
1.  **Generate Mode:** Finds and returns a solution path (e.g., `?- find_exit(M, A)`).
2.  **Verify Mode:** Checks if a provided path is valid (e.g., `?- find_exit(M, [down, right])`).

## Files
| File Name | Role | Description |
| :--- | :--- | :--- |
| `maze_solver.pl` | **Main Program** | Contains the core implementation, including maze validation, movement logic, and the recursive DFS algorithm. |
| `example.pl` | **Test Data** | Contains pre-defined test mazes (`simple_map`, `basic_map`, etc.) and the `display_map` predicate. |
| `test.pl` | **Stress Testing** | Contains the `gen_map/4` predicate used to create large, random mazes for testing robustness. |
| `devlog.md` | **Documentation** | Records the entire development process across all sessions. |

## How to Run

### 1. Load All Files
    To run any query, you must load all three primary project files (this includes the maze generator).

    From the command line:
    ```bash

    swipl -s maze_solver.pl -s example.pl -s test.pl

    Then in the Prolog prompt:
    prolog?- simple_map(M), find_exit(M, A).
    A = [right, right].

    ?- basic_map(M), find_exit(M, A).
    A = [down, left, down].
    Display and Solve
    prolog?- basic_map(M), display_map(M), find_exit(M, A).
    This will show the maze visually, then display the solution.
    Verify a Specific Solution
    prolog?- simple_map(M), find_exit(M, [right, right]).
    true.

# Implementation Details
Algorithm:
    The solver uses depth-first search (DFS) with backtracking:
    Validate the maze structure
    Find the start position
    Recursively try moving in each direction (up, down, left, right)
    Track visited cells to prevent infinite loops
    When an exit is reached, build the action list during recursion unwinding

ß