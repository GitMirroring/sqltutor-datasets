CLEANFILES = unesco_wh.lock unesco_data.lock unesco_dataset.lock unesco.lock  
EXTRA_DIST = unesco_wh.sql  unesco_data.sql  unesco_dataset.sql  unesco.sql   

all :

install : $(CLEANFILES)

.sql.lock :
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$< 
	@touch $@
