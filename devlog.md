Development Log - CS4337 Project 2

## December 6th: 10:44PM (Saturday)
### SESSION 1 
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

#### SESSION 2  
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

### Session 2 Reflection

**What I accomplished:**
Today I implemented the position-finding predicates. I can now locate where the start cell is in the maze and access any cell by its coordinates. I added find_start/3, get_cell/4, and valid_position/3.

**How it works:**
The find_start predicate searches through the maze recursively, keeping track of both row and column indices as it goes. When it finds the 's' cell, it returns those coordinates. I learned about nth0/3, which is a built-in Prolog predicate that accesses list elements by index. I use it twice - once to get the row, then again to get the specific cell in that row.

**Testing results:**
All my tests passed. The start positions came back correct for all the test mazes. The get_cell predicate retrieves the right values, and valid_position correctly identifies when coordinates are out of bounds.

**Challenges:**
I had a syntax error at first - I was missing a closing parenthesis on one of the lines. It took a bit to figure out what was wrong. Also, remembering that coordinates start at 0 instead of 1 required some mental adjustment. Tracking two indices at once (row and column) was more complex than just counting in Session 1.

**What I learned:**
I'm getting more comfortable with recursion in Prolog. Adding an extra parameter to track state (like the current row index) is a useful pattern. The coordinate system has (0,0) at the top-left, with rows increasing downward and columns increasing to the right.

**Next session:**
I'll work on movement - calculating new coordinates when moving in the four directions. Up should decrease the row, down increases it, left decreases column, and right increases it. I'll need to make sure moves don't go through walls or off the edge of the maze.


#### SESSION 3: 
## December 8, 2025 1:37 Am 
### Thoughts So Far

After Session 2, I can now find positions in the maze and access cells by coordinates. The next logical step is to implement movement - actually calculating where you end up when you move in a direction.

I need to understand how coordinates change with each movement:
- Up should decrease the row (moving toward row 0)
- Down should increase the row (moving away from row 0)
- Left should decrease the column (moving toward column 0)
- Right should increase the column (moving away from column 0)

I also need to validate moves - not every direction from every position is valid. I can't move through walls, and I can't move off the edge of the maze. Luckily I already have valid_position and get_cell from Session 2, so I can use those.

### Session 3 Goals

For this session, I plan to:
1. Understand the coordinate system and how movement changes coordinates
2. Implement movement calculation for all 4 directions
3. Create a predicate to validate that a move is legal (not a wall, not out of bounds)
4. Test movement from various positions in the maze
5. Make sure I can determine all valid moves from any given position

### Session 3 Reflection

**What I accomplished:**
I implemented movement logic for all four directions. I can now calculate new coordinates when moving up, down, left, or right, and validate whether a move is legal. I added try_move/6 which handles the direction and calculates the new position, and valid_move/3 which checks if a position is safe to move to.

**How it works:**
The try_move predicate has four rules, one for each direction. Each rule does simple arithmetic to calculate the new position - up decreases row, down increases row, left decreases column, right increases column. Then it calls valid_move to make sure the new position is within bounds and not a wall. The valid_move predicate reuses my valid_position and get_cell predicates from Session 2, which felt satisfying since I could build on what I already had.

**Testing results:**
All the movement tests passed. Moving right from the start in simple_map works correctly. Moving in invalid directions (like left or up from the start) correctly fails. Testing from position (1,1) in basic_map showed that up and left work but down and right hit walls, which matches what the maze actually looks like.

**Challenges:**
At first I had to really think about which direction increases vs decreases which coordinate. I kept wanting to think of it like a normal graph where up increases, but in this coordinate system up actually decreases the row number. Once I drew it out on paper with the row and column numbers labeled, it made more sense. The actual coding was pretty straightforward once I understood the coordinate system.

**What I learned:**
Building on previous work makes things easier - I could reuse valid_position and get_cell instead of writing everything from scratch. Simple arithmetic for movement (just adding or subtracting 1) can be powerful when combined with validation logic. The coordinate system where (0,0) is top-left takes some getting used to but is standard in programming.

**Next session:**
Session 4 is the big one - implementing the actual pathfinding algorithm. I'll need to put together everything from Sessions 1-3: validation, finding the start, and movement. I'll use depth-first search with backtracking to try different paths through the maze until I find one that reaches the exit. This will be the most complex part of the project.

## SESSION 4 
## December 9th: Tuesay 12:31 AM 
### Thoughts So Far

I've completed the foundation work in Sessions 1-3. I can validate mazes, find positions, and calculate movement. Now comes the challenging part - actually finding a path from start to exit.

This is where I'll implement depth-first search. The idea is to start at the 's' cell and try moving in each direction. If a direction leads to the exit, great! If not, I'll recursively try from that new position. I need to track where I've been so I don't go in circles.

I'm a bit nervous about this session because it's the most complex algorithm. I'll need to think carefully about:
- The base case (when do I stop recursing?)
- The recursive case (how do I try different paths?)
- How to track visited cells
- How to build up the action list as I find the solution

I know Prolog's backtracking will help - if one path doesn't work, it'll automatically try another. That's the power of Prolog for this kind of problem.

### Session 4 Goals

For this session, I plan to:
1. Update find_exit/2 to actually call the solving algorithm (not just validation)
2. Implement solve_maze/5 with proper base case (reaching exit)
3. Implement try_moves/4 to attempt all four directions
4. Add visited tracking to prevent infinite loops
5. Build the action list as I recursively find the path
6. Test with simple mazes first, then more complex ones

This is the core of the project. Once this works, I'll have a complete maze solver.
December 9, 2025 7:28 PM 
**What I accomplished:**
This was the big session - I implemented the actual pathfinding algorithm. I updated find_exit/2 to call the solver, implemented solve_maze/5 using depth-first search, and created try_moves/4 to attempt movement in all four directions. The maze solver is now fully functional and can find paths from start to exit.

**How it works:**
The algorithm uses depth-first search with backtracking. Starting from the 's' cell, it tries moving in each direction (up, down, left, right). For each valid move, it recursively tries to solve from that new position. It tracks visited cells in a list to avoid going in circles. When it reaches an 'e' cell, that's the base case - it returns an empty action list and starts building the solution as the recursion unwinds. Each successful move gets prepended to the action list as we return.

**The breakthrough moment:**
When I first tested simple_map and got [right, right] back, that was incredible. Seeing the algorithm actually work after building all the pieces over four sessions felt really satisfying. Then watching it solve basic_map with [down, left, down] confirmed the algorithm handles more complex mazes too.

**Testing results:**
All the important tests passed. Simple_map solves to [right, right]. Basic_map solves to [down, left, down]. The solver correctly verifies that [right, right] is valid for simple_map and correctly rejects [left, left] as invalid. Bad mazes with wrong numbers of starts correctly fail validation before any pathfinding happens.

**Challenges:**
I had several technical issues to work through. First there was a syntax error where I had a period after validate_maze instead of a comma, which broke the whole predicate. Then I had _Actions in the parameter but Actions in the body - that mismatch caused singleton variable errors. The biggest issue was forgetting to import the lists library, which is needed for the member/2 predicate. Once I added use_module(library(lists)) at the top, everything worked.

**Understanding depth-first search:**
This algorithm explores one path completely before trying another. When it hits a dead end, Prolog's built-in backtracking automatically tries a different direction. The visited list is crucial - without it, the solver would go in circles forever. The way the action list builds during the return from recursion is elegant - each level adds its move to the front of what comes after.

**What I learned:**
Prolog's backtracking is powerful for search problems. You just define the rules and Prolog explores the search space automatically. Tracking state through recursion (the visited list) is a key pattern. The member/2 predicate needs to be imported even though it feels like it should be built-in. Building solutions during the return from recursion is a natural pattern in Prolog.

## SESSION 5 
## December 10, 2025 3:04 PM 
### Session 5 Goals

For this session, I plan to:
1. Test with all provided example mazes
2. Test edge cases (1x1 maze, mazes with multiple exits, long paths)
3. Verify error handling (invalid mazes fail correctly)
4. Make sure the solver handles various maze configurations
5. Document any issues found and fix them
6. Ensure the code is ready for final cleanup

This is about building confidence that the solver is solid and won't break on unexpected input.

### Session 5 Reflection

**What I accomplished:**
I ran comprehensive tests on all the provided example mazes. Every valid maze solved correctly, and every invalid maze failed as expected. The solver handles simple mazes, complex mazes, and correctly rejects bad inputs.

**Testing results:**
All three valid example mazes (simple_map, basic_map, basic_map2) solved successfully. All four bad mazes correctly failed validation. The solutions I got matched what I expected from manually tracing through the mazes. The display_map integration works nicely for visualizing the mazes before solving them.

**What I learned:**
The solver is robust. The validation catches problems before any pathfinding happens, which is good design. The depth-first search finds valid paths consistently. I'm confident this code will work on the cs1/cs2 machines since it uses only standard Prolog features.

## SESSION 6 
## December 10, 2025 4:02 PM 
### Session 6 Overview and Everything I did
This was essentailly the last part 
The primary goal of this final session was to finalize all project requirements for submission readiness:
1.  Complete final, comprehensive testing across all modes (Generation, Verification, Validation, Stress Testing).
2.  Resolve the module loading issue encountered with `test.pl` in the interactive Prolog shell.
3.  Create the required `README.md` documentation file, detailing the project structure and execution.
4.  Perform final commits for the code and documentation to establish a clean commit history.
**Final Testing & Resolution:**
The bulk of the code was functional after Session 4. Session 5 confirmed all unit tests passed.
**Creation of `README.md`:**
The `README.md` file was created to document the required file roles, provide easy execution instructions for the grader, and clearly detail the two operational modes of the `find_exit/2` predicate.

**Overall Project Requirements Met:**
- **Functionality:** `find_exit/2` works in both generation (unbound Actions) and verification (bound Actions) modes.
- **Validation:** Maze validation correctly ensures exactly one start 's' and at least one exit 'e'.
- **Pathfinding:** The core `solve_maze/5` predicate successfully uses a visited list to prevent infinite cycles, even in highly complex mazes generated by `test.pl`.

**What I Learned:**
My greatest lesson from this project was the power and elegance of **Prolog's built-in backtracking**. I learned that for search problems like mazes, you don't write the loops; you just write the rules (`try_moves`) and Prolog automatically explores the entire search space. The recursive definition of `solve_maze` and `try_moves` allowed the solution list (`Actions`) to be built *as the recursion unwound* from the base case (finding 'e'). This felt fundamentally different from imperative languages. I also learned the necessity of external libraries (`library(lists)` for `member/2`) and the nuances of correctly loading multiple files, especially those defined as modules.