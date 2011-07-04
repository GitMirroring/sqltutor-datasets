SELECT sqltutor.init_dataset ('nobel');
SELECT sqltutor.add_ds_source('nobel', 2008, 'http://nobelprize.org/');
SELECT sqltutor.add_ds_table ('nobel', 1, 'nobel', 'year, subject, winner');
