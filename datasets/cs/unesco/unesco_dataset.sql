SELECT sqltutor.init_dataset ('unesco');
SELECT sqltutor.add_ds_source('unesco', 2007, 'http://whc.unesco.org/en/list/');
SELECT sqltutor.add_ds_table ('unesco', 1, 
                 'unesco', 'pamatka, kategorie, zeme, region, zapis, doplneni');
