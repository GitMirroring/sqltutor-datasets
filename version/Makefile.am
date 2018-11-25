CLEANFILES = version.lock
EXTRA_DIST = version.sql

all :

install : $(CLEANFILES)

.sql.lock :
	@sed s/VERSION/$(VERSION)/g < $(srcdir)/$< | $(PSQL) $(SQLTUTOR_DATABASE)
	@touch $@
