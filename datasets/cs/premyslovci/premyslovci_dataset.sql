SELECT sqltutor.init_dataset ('premyslovci');
SELECT sqltutor.add_ds_source('premyslovci', 2007, 'http://www.vicher.cz/');
SELECT sqltutor.add_ds_table ('premyslovci', 1, 'premyslovci', 
                              'id, jmeno, narozeni, umrti, otec, matka, rod');
