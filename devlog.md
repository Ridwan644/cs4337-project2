Development Log - CS4337 Project 2

## December 6th: 10:44PM (Saturday)
Initial Thoughts: 
I am beginning Project 2, which requires me to implement a Prolog Maze solver. 
The core requirement is creating a find_exit/2 predicate that can solve mazes represented as 2d Lists. 
What I understand about the project and Notes: 
-Mazes are lists of rows, each row is a list of cells 
-Cell Types: f(floor), w(wall), s(start), e(exit) 
-Must have exactly one start at least one exit 
-Actions are: left, right, up, down
-The predicate must work even when Actions is unbound (generate solutions) 
-Must validate moves(no going through walls or off the maze) 

Overall Approach: I am planning to break this down into smaller predicates 
-Validate the maze structure
-Find the start position coordinates 
-Implement movement predicates for each direction 
-Possibly use dfs to back to explore paths 
-Track visited positions to prevent cycles 

Session 1 Plan: 
1.)set up git repo 
2.)create and commit the inital devlog 
3.)create the basic maze_solver.pl file structure 
4.)Implement maze validation helper predicates 
-Count cells of a specific type 
-Validate exactly 1 start and at least 1 exit 
5.)Test validation with the provided example mazes 
6.)make at least 2-3 commits showing incremental progress 
I'm keeping my goals modest for the first session, 
just getting the foundation set up and working on validation logic. 
I do not expect to have pathfinding working yet. 


## Session 1 Reflection 
- Set up git repo and initial project structure 
- Craeted basic maze_solver.pl file 
- Implemented validate_maze/1 predicate 
- Implemented count_cells/3 to count cell types in entire maze 
-Implemented count_in_row/3 helper predicate for counting in single rows
-Added provided example.pl and test.pl files
The validation uses a recursive approach to count cell types 
Validate maze/1 checks that maze is not empty and has exaclty 1 start and at least 1 exit 
count_cells/3 recursively processes each row of the maze 
count_in_row/3 counts occurrences of a specific cell type in a singl erow 

Challenges encounter: 
- adjusting to prolog syntax is a little weird at first, ahve to search up documentation 
-Had to install SWI-prolog using homebrew on Mac 

Next Session Plans: 
- Implement `find_start/3` to locate the start position (row, column)
- Create helper predicates for accessing cells at specific coordinates
- Understand the coordinate system (0-indexed rows and columns)
- Test finding start positions in various mazes

## December 7th: 3:44PM (Saturday)
### Thoughts So Far

After completing Session 1, I have a working maze validator that can count cells recursively. I understand how recursion works - breaking down a problem into smaller pieces until we hit a base case, then building the answer back up.

Now I need to actually FIND where things are in the maze. Session 1 only counted cells, but now I need to know their positions (row and column). This will be crucial for later when I need to move around the maze.

I'm thinking about how coordinates work:
- Rows are indexed from top to bottom (0, 1, 2, ...)
- Columns are indexed from left to right (0, 1, 2, ...)
- I'll need to track both row index and column index as I search

### Session 2 Goals

For this session, I plan to:
1. Implement `find_start/3` to locate the start cell's coordinates
2. Create `get_cell/4` to retrieve a cell at specific (Row, Col)
3. Implement `valid_position/3` to check if coordinates are within bounds
4. Understand how to use `nth0/3` for 0-indexed list access
5. Test finding start positions in various mazes

I expect this to be easier than Session 1 since I now understand recursion. The main challenge will be tracking TWO indices (row and column) instead of just counting.