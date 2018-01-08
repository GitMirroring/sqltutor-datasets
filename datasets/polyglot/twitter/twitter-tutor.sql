/* This work is licensed under a Creative Commons Attribution 4.0
   International License.

   ---------------------------------------------------------------------------
   Copyright (c) 2017- 2018 by Burkhardt Renz. All rights reserved.
   Database Twitter Tutorial with SQLTutor
   $Id: twitter-tutor.sql 4262 2017-12-14 07:47:34Z br $
   ---------------------------------------------------------------------------
*/

BEGIN;

CREATE SCHEMA IF NOT EXISTS sqltutor;
SET search_path TO sqltutor;

select init_dataset ('twitter');
select add_ds_source('twitter', 2018, 'Burkhardt Renz');
select add_ds_table ('twitter', 1, 'twitter', 'twuser, follower');


/* function parameters
   -------------------
   init_dataset           (dsname text)
   sqltutor.add_ds_source (dataset text, year int, source text)
   add_ds_table           (dataset text, ord int, ds_table text, columns text)
   insert_problem         (dataset text, problem_id int, points int,
                           category text)
   insert_question        (dataset text, problem_id int, q_ord int,
                           lang char(2), question text)s
   insert_answer          (dataset text, problem_id int, priority int,
                           answer text)
*/

/* The questions and answers
*/

select insert_problem ('twitter', 1, 1, 'select');

select insert_question('twitter', 1, 1, 'en',
$$	
Find all followers of 'Jack.'
$$);

select insert_question('twitter', 1, 1, 'de',
$$
Ermitteln Sie alle Follower von Jack.
$$);

select insert_question('twitter', 1, 1, 'cs',
$$	
Zjistite, které sledující má 'Jack'.
$$);

/* ----------------------------------------------------------------- */

select insert_answer('twitter', 1, 1,
$$
SELECT Follower
FROM   Twitter
WHERE  TwUser = 'Jack'
$$);

/* ================================================================= */

select insert_problem ('twitter', 2, 2, 'select');

select insert_question('twitter', 2, 1, 'en',
$$
Retrieve all followers of the followers of 'Anne'.
$$);

select insert_question('twitter', 2, 1, 'de',
$$
Ermitteln Sie die Follower der Follower von 'Anne'.
$$);

select insert_question('twitter', 2, 1, 'cs',
$$
Vyhledejte všechny sledující sledujících Anny ('Anne').
$$);

/* ----------------------------------------------------------------- */

select insert_answer('twitter', 2, 1,
$$
SELECT F2.Follower
FROM   Twitter F1, Twitter F2
WHERE  F1.Follower = F2.TwUser
  AND  F1.TwUser = 'Anne';
$$);

/* ================================================================= */

select insert_answer('twitter', 2, 2,
$$
WITH FollowedByFollower
AS   (SELECT F1.TwUser as T, F2.Follower as F
      FROM Twitter F1, Twitter F2
      WHERE F1.Follower = F2.TwUser)
  SELECT F
  FROM FollowedByFollower
  WHERE T = 'Anne'	
$$);

select insert_problem ('twitter', 3, 4, 'select');

select insert_question('twitter', 3, 1, 'en',
$$	
Retrieve the twitter users and all followers of the followers of every
one of them.
$$);

select insert_question('twitter', 3, 1, 'de',
$$	
Ermitteln Sie die Twitter-User und die Follower der Follower von ihnen.
$$);

select insert_question('twitter', 3, 1, 'cs',
$$
Vyhledejte uživatele twitteru a všechny sledující sledujících každého
z nich.
$$);

/* ----------------------------------------------------------------- */

select insert_answer('twitter', 3, 1,
$$
SELECT F1.TwUser, F2.Follower
FROM   Twitter F1, Twitter F2
WHERE  F1.Follower = F2.TwUser
$$);

select insert_answer('twitter', 3, 2,
$$
WITH FollowedByFollower
AS   (SELECT F1.TwUser as T, F2.Follower as F
      FROM Twitter F1, Twitter F2
      WHERE F1.Follower = F2.TwUser)
  SELECT T, F
  FROM FollowedByFollower
$$);

/* ================================================================= */

select insert_problem ('twitter', 4, 8, 'select');

select insert_question('twitter', 4, 1, 'en',
$$	
Retrieve all followers of the followers of the followers ... of 'Anne'.
$$);

select insert_question('twitter', 4, 1, 'de',
$$
Ermitteln Sie die Follower der Follower der Follower ... 'Anne'.
$$);

select insert_question('twitter', 4, 1, 'cs',
$$	
Vyhledejte všechny sledující sledujících sledujících uživatele 'Anne'.
$$);

/* ----------------------------------------------------------------- */

select insert_answer('twitter', 4, 1,
$$
WITH RECURSIVE Follower(T,F)
AS   (SELECT TwUser as T, Follower as F FROM Twitter
	    UNION
      SELECT Follower.T, Twitter.Follower as F
      FROM Follower, Twitter
      WHERE Follower.F = Twitter.TWUser)
  SELECT F 
  FROM Follower
  WHERE T = 'Anne'	
$$);

/* ================================================================= */

select insert_problem ('twitter', 5, 8, 'select');

select insert_question('twitter', 5, 1, 'en',
$$	
Retrieve all followers of the followers of the followers ... of 'Jack'.
$$);

select insert_question('twitter', 5, 1, 'de',
$$
Ermitteln Sie die Follower der Follower der Follower ... 'Jack'.
$$);

select insert_question('twitter', 5, 1, 'cs',
$$	
Vyhledejte všechny sledující sledujících sledujících uživatele 'Jack'.
$$);

/* ----------------------------------------------------------------- */

select insert_answer('twitter', 5, 1,
$$
WITH RECURSIVE Follower(T,F)
AS   (SELECT TwUser as T, Follower as F FROM Twitter
	    UNION
      SELECT Follower.T, Twitter.Follower as F
      FROM Follower, Twitter
      WHERE Follower.F = Twitter.TWUser)
  SELECT F 
  FROM Follower
  WHERE T = 'Jack'	
$$);

/* ================================================================= */

select insert_problem ('twitter', 6, 12, 'select');

select insert_question('twitter', 6, 1, 'en',
$$	
Retrieve the twitter users and all followers of the followers of the
followers ...  of them, i.e. the transitive closure of the relation.
$$);

select insert_question('twitter', 6, 1, 'de',
$$
Ermitteln Sie die Twitter-User und die Follower der Follower der Follower ... 
von ihnen, d.h. den transitiven Abschluss der Relation.
$$);

select insert_question('twitter', 6, 1, 'cs',
$$	
Vyhledejte uživatele twitteru a všechny sledující sledujujících
sledujících každého z nich, tj. transitivní uzávěr relace.
$$);

/* ----------------------------------------------------------------- */

select insert_answer('twitter', 6, 1,
$$
WITH RECURSIVE Follower(T,F)
AS   (SELECT TwUser as T, Follower as F FROM Twitter
	    UNION
      SELECT Follower.T, Twitter.Follower as F
      FROM Follower, Twitter
      WHERE Follower.F = Twitter.TWUser)
  SELECT T, F 
  FROM Follower
  ORDER BY T
$$);

/* ================================================================= */

-- /* tutorial
--  */
-- 
-- select init_tutorial('en', 'SQLTutor');
-- select insert_dataset('SQLTutor', 'en', 'twitter');
-- 
-- select init_tutorial('de', 'SQLTutor');
-- select insert_dataset('SQLTutor', 'de', 'twitter');
-- 
-- moved to ../tutorials

COMMIT;
