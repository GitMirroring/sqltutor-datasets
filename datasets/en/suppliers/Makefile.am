CLEANFILES = sap-create.lock  sap-tutor.lock
EXTRA_DIST = sap-create.sql   sap-tutor.sql 

all :

install : $(CLEANFILES)

.sql.lock :
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
