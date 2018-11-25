CLEANFILES = tramvaje_data.lock tramvaje_dataset.lock tramvaje.lock
EXTRA_DIST = tramvaje_data.sql  tramvaje_dataset.sql  tramvaje.sql

all :

install : $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
