SELECT sqltutor.init_dataset ('buses');
SELECT sqltutor.add_ds_source('buses', 2008, 'http://sqlzoo.net/');
SELECT sqltutor.add_ds_table ('buses', 1, 'stops',   'id, name');
SELECT sqltutor.add_ds_table ('buses', 2, 'route',   'num, company, pos, stop');
