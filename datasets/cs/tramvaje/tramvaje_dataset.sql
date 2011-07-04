SELECT sqltutor.init_dataset('tramvaje');
SELECT sqltutor.add_ds_source('tramvaje', 2008, 'http://www.dp-praha.cz');
SELECT sqltutor.add_ds_table('tramvaje', 1, 'zastavky', 'id, zastavka');
SELECT sqltutor.add_ds_table('tramvaje', 2, 'linky',    
                             'linka, smer, poradi, zastavka_id');
