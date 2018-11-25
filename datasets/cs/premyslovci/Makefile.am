CLEANFILES = premyslovci_data.lock premyslovci_dataset.lock premyslovci.lock
EXTRA_DIST = premyslovci_data.sql  premyslovci_dataset.sql  premyslovci.sql

all :

install : $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
