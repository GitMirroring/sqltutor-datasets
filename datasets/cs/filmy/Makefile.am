CLEANFILES = filmy_data.lock filmy_dataset.lock filmy.lock
EXTRA_DIST = filmy_data.sql  filmy_dataset.sql  filmy.sql

all :

install : $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
