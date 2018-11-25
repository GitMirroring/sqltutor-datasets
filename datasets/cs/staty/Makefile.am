CLEANFILES = staty_data.lock staty_dataset.lock staty.lock
EXTRA_DIST = staty_data.sql  staty_dataset.sql  staty.sql

all :

install : $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
