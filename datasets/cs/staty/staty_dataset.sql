SELECT sqltutor.init_dataset ('staty');
SELECT sqltutor.add_ds_source('staty', 2006, 
         'http://unstats.un.org/unsd/demographic/products/socind/inc-eco.htm');
SELECT sqltutor.add_ds_table ('staty', 1, 
                                       'staty', 'stat, region, populace, hdp');
