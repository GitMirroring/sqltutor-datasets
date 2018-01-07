/* This work is licensed under a Creative Commons Attribution 4.0
   International License.

   ---------------------------------------------------------------------------
   Copyright (c) 2015 - 2017 by Burkhardt Renz. All rights reserved.
   Datenbank Twitter für Beispiele von Rekusrion in SQL
   $Id: twitter-create.sql 4262 2017-12-14 07:47:34Z br $
   ---------------------------------------------------------------------------
*/

/* The Twitter Database Structure
*/

BEGIN;

CREATE SCHEMA IF NOT EXISTS sqltutor_data;
SET search_path TO sqltutor_data;

DROP TABLE IF EXISTS FollowedBy;

create table FollowedBy (
  TwUser     varchar(20),
  Follower   varchar(12) not null,
  primary key (TwUser, Follower)
);

/* The Twitter Database Content
*/

insert into FollowedBy (TWUser, Follower)
  values ('Jack', 'Sarah'),
         ('Sarah', 'Justin'),
         ('Sarah', 'Jenny'),
         ('Justin', 'Jenny'),
         ('Justin', 'Tommy'),
         ('Tommy', 'Jack'),
         ('Anne', 'Bob'),
         ('Bob', 'Clara');

COMMIT;
