SELECT sqltutor.init_dataset ('pracoviste');
SELECT sqltutor.add_ds_source('pracoviste', 2007, 'Pavel Stěhule');
SELECT sqltutor.add_ds_table ('pracoviste', 1, 'pracoviste',  'kod, popis');
SELECT sqltutor.add_ds_table ('pracoviste', 2, 'zamestnanci', 
                              'id, jmeno, prijmeni, pracoviste_kod, vek');
SELECT sqltutor.add_ds_table ('pracoviste', 3, 'mzdy', 
                              'id, vlozeno, zamestnanec_id, castka');
