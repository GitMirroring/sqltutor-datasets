CLEANFILES = vodocty_data.lock vodocty_dataset.lock vodocty.lock  
EXTRA_DIST = vodocty_data.sql  vodocty_dataset.sql  vodocty.sql  

all :

install : $(CLEANFILES)

.sql.lock :
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$< 
	@touch $@

