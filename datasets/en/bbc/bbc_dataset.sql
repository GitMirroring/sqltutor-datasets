SELECT sqltutor.init_dataset ('bbc');
SELECT sqltutor.add_ds_source('bbc', 2008, 'http://sqlzoo.net/');
SELECT sqltutor.add_ds_table ('bbc', 1, 'bbc', 'name, region, area, population, gdp');
