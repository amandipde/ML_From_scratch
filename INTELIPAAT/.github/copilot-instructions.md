# Copilot Instructions for this Project

This repository is an educational learning folder containing Python notebooks and SQL scripts, not a production service.

- Project layout:
  - `Python/` contains Jupyter notebooks (`.ipynb`) with Python tutorial examples, numpy exercises, and OOP practice.
  - `SQL/` contains SQL query scripts for database learning and assignments.

- Editing guidance:
  - Preserve notebook structure and markdown narrative when editing `.ipynb` files.
  - Prefer adding or fixing code inside existing notebook cells rather than restructuring the repository.
  - Keep Python examples simple and consistent with the existing style: basic variable types, collections, loops, functions, classes, and numpy operations.
  - For SQL files, preserve the learning-oriented T-SQL style with `CREATE DATABASE`, `USE`, `GO`, `CREATE TABLE`, `SELECT`, `INSERT`, `UPDATE`, and `DELETE` examples.

- Environment assumptions:
  - The notebooks use a Python 3 kernel (`python3` / `3.13` in metadata).
  - `numpy` is the primary external library referenced in `Python/20jun.ipynb`.
  - There is no detected package manifest, build script, or CI configuration in the root of the project.

- Important constraints:
  - Do not invent a higher-level application architecture or add service boundaries that are not present.
  - Do not assume repository-level git workflows or CI; the current project is a local learning workspace.
  - Avoid adding heavy dependencies or package management files unless explicitly requested.

- Key files to reference:
  - `Python/20jun.ipynb`
  - `Python/assignment_1.ipynb`
  - `Python/assignment_2.ipynb`
  - `Python/oop.ipynb`
  - `SQL/test.sql`
  - `SQL/assignment1.sql`

If any section of the project is unclear, ask for clarification before making broad changes.
