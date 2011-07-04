CLEANFILES = movies_data.lock movies_dataset.lock movies.lock  
EXTRA_DIST = movies_data.sql  movies_dataset.sql  movies.sql  

all :

install : $(CLEANFILES)

.sql.lock :
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$< 
	@touch $@
