# Simple Prolog Example: Students and Courses

This repository is a **complete, small Prolog example** designed to help you understand the basic structure of a Prolog program prior to larger homework assignments.

The purpose of this example is to show:

- facts
- rules
- queries
- variables
- unification
- backtracking
- recursion

---

## File in This Example

- `example.pl` — the complete Prolog example
- `install_Prolog.pdf` — an installation guide for Ubuntu 24.04
---

## What This Example Represents

This example models a very small academic knowledge base.

It contains facts about:

- which courses students have completed
- which courses are prerequisites for other courses

It also contains rules that allow Prolog to infer:

- whether a student is eligible for a course through a direct prerequisite
- whether one course depends on another course, directly or indirectly

---

## How to Start Prolog

On Ubuntu, start SWI-Prolog like this:

```bash
swipl
```

You should then see the Prolog prompt:

```text
?-
```

---

## How to Load the File

At the Prolog prompt, load the example file like this:

```prolog
?- [example].
```
Make sure to end statements with  a period. This tells the REPL the command is complete. Otherwise, it assumes there is more to come on the next line.

If the file loads correctly, Prolog will respond with something like:

```prolog
true.
```

Now the facts and rules in `example.pl` are available for queries.

---

## What a Prolog Program Is

A Prolog program is usually built from three things:

### 1. Facts
Facts are statements that are simply given as true.

Example:

```prolog
completed(robert, cs1).
```

This means:

> robert completed CS1.

### 2. Rules
Rules define derived truths.

Example:

```prolog
eligible_for_direct(Student, Course) :-
    prerequisite(Course, Prereq),
    completed(Student, Prereq).
```

This means:

> A student is eligible for a course if that course has a prerequisite and the student completed that prerequisite.

### 3. Queries
Queries are the questions you ask Prolog.

Example:

```prolog
?- completed(robert, cs1).
```

This asks:

> Is it true that robert completed CS1?

---

## Important Syntax Notes

### Lowercase names
Names such as `robert`, `cs1`, and `ai` begin with lowercase letters.  
These are atoms in Prolog.

### Uppercase names
Names such as `Student`, `Course`, `Prereq`, and `X` begin with uppercase letters.  
These are variables.

### Periods matter
Each fact and rule ends with a period.

### `:-` means “if”
This symbol is used in rules.

Example:

```prolog
eligible_for_direct(Student, Course) :-
    prerequisite(Course, Prereq),
    completed(Student, Prereq).
```

This is read as:

> `eligible_for_direct(Student, Course)` is true if `prerequisite(Course, Prereq)` is true and `completed(Student, Prereq)` is true.

---

## Queries to Try

### 1. Ask whether a fact is true

```prolog
?- completed(robert, cs1).
```
(don't forget to end with a period)

Expected result:

```prolog
true.
```

This means Prolog found a matching fact.

---

### 2. Ask for a variable binding

```prolog
?- completed(robert, X).
```

Expected result:

```prolog
X = cs1 ;
X = discrete_math.
```
Note: you will only see one line at a time and you have to press ; to continue. In other words, the ; you see above is something you type.


This means:

- Prolog first finds `X = cs1`
- if you ask for another solution, Prolog backtracks and finds `X = discrete_math`

This is your first example of **backtracking**.

---

### 3. Ask whether a student is directly eligible for a course

```prolog
?- eligible_for_direct(robert, ai).
```

Expected result:

```prolog
true.
```

Why?

Because:

- `ai` has prerequisite `discrete_math`
- robert completed `discrete_math`

So Prolog can prove the rule.

---

### 4. Ask who is directly eligible for a course

```prolog
?- eligible_for_direct(X, ai).
```

Expected result:

```prolog
X = robert ;
X = morgan.
```

This means Prolog found all values of `X` that satisfy the rule.

---

### 5. Ask what a course depends on

```prolog
?- depends_on(ai, X).
```

Expected result:

```prolog
X = cs2 ;
X = discrete_math ;
X = cs1.
```

This is the most important query in the example.

Why?

Because:

- `ai` directly depends on `cs2`
- `ai` directly depends on `discrete_math`
- `cs2` depends on `cs1`
- therefore `ai` also indirectly depends on `cs1`

This is an example of **recursion** in Prolog.

---

### 6. Ask whether one course depends on another

```prolog
?- depends_on(ai, cs1).
```

Expected result:

```prolog
true.
```

This is true because:

- `ai` depends on `cs2`
- `cs2` depends on `cs1`

So Prolog proves the dependency recursively.

---

## What Unification Means Here

One of the most important ideas in Prolog is **unification**.

When you write a query like:

```prolog
?- completed(robert, X).
```

Prolog tries to make that query match a fact such as:

```prolog
completed(robert, cs1).
```

The variable `X` is unified with `cs1`.

So in Prolog, variables are not used like normal mutable variables in Python or C/C++.  
Instead, they become bound when Prolog finds values that make a statement true.

---

## What Backtracking Means Here

When more than one answer is possible, Prolog can search for another answer.

For example:

```prolog
?- completed(robert, X).
```

Prolog first finds:

```prolog
X = cs1
```

If you request another answer, Prolog tries again and finds:

```prolog
X = discrete_math
```

That process is called **backtracking**.

Prolog tries one possibility. If more answers may exist, it can go back and try another path.

---

## What Recursion Means Here

This rule is recursive:

```prolog
depends_on(Course, Prereq) :-
    prerequisite(Course, Intermediate),
    depends_on(Intermediate, Prereq).
```

It says:

> A course depends on a prerequisite if the course has some intermediate prerequisite that itself depends on the prerequisite.

This allows Prolog to discover indirect prerequisite chains.

Without recursion, Prolog would only know direct prerequisite relationships.

---

## Why This Example Matters

This example is small, but it demonstrates the main shift in Prolog thinking.

In Python, C/C++, Racket, or Haskell, you often ask:

> What steps should the computer perform?

In Prolog, the better question is:

> What facts are true, what rules are true, and what question am I asking?

That is why Prolog is considered a logic programming language.

---

## Suggested Study Steps

1. Open `example.pl`
2. Read every fact carefully
3. Read each rule and describe it in plain English
4. Start `swipl`
5. Load the file with:

```prolog
?- [example].
```

6. Run all example queries from this README
7. Change or add one fact and reload the file
8. Observe how the answers change

---

## Reloading After Changes

If you edit the file and save it, you can reload it in SWI-Prolog with:

```prolog
?- make.
```

This is useful while experimenting.

---

## Summary

This example demonstrates a simple but complete Prolog program built from:

- facts
- rules
- queries

It also demonstrates:

- variables
- unification
- backtracking
- recursion

That is the foundation you need before moving to larger assignments.

