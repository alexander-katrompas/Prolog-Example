% ----------------------------------------
% Simple Prolog Example
% Facts, rules, and queries
% ----------------------------------------

% Facts: which courses students have completed
completed(robert, cs1).
completed(robert, discrete_math).
completed(jordan, cs1).
completed(morgan, discrete_math).

% Facts: direct prerequisite relationships
prerequisite(cs2, cs1).
prerequisite(ai, cs2).
prerequisite(ai, discrete_math).

% Rule: a student is eligible for a course if
% they have completed one required prerequisite
eligible_for_direct(Student, Course) :-
    prerequisite(Course, Prereq),
    completed(Student, Prereq).

% Rule: a course depends on another course if
% that other course is a direct prerequisite
depends_on(Course, Prereq) :-
    prerequisite(Course, Prereq).

% Rule: recursive version
% a course depends on another course if it has
% an intermediate prerequisite that depends on it
depends_on(Course, Prereq) :-
    prerequisite(Course, Intermediate),
    depends_on(Intermediate, Prereq).

