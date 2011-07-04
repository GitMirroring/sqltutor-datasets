CLEANFILES = buses_data.lock buses_dataset.lock buses.lock  
EXTRA_DIST = buses_data.sql  buses_dataset.sql  buses.sql  

all :

install : $(CLEANFILES)

.sql.lock :
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$< 
	@touch $@


