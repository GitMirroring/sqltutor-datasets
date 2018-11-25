CLEANFILES = pracoviste_data.lock pracoviste_dataset.lock pracoviste.lock
EXTRA_DIST = pracoviste_data.sql  pracoviste_dataset.sql  pracoviste.sql

all :

install : $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
