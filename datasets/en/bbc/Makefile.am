CLEANFILES = bbc_data.lock bbc_dataset.lock bbc.lock
EXTRA_DIST = bbc_data.sql  bbc_dataset.sql  bbc.sql

all :

install : $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
