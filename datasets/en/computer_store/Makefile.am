CLEANFILES = computer_store.lock
EXTRA_DIST = computer_store. sql

all :

install : $(CLEANFILES)

cs.nobel_data.lock : cs.nobel.lock

.sql.lock :
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$< 
	@touch $@


