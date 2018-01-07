CLEANFILES = version.lock
EXTRA_DIST = version.sql

all :

install : $(CLEANFILES)

.sql.lock :
	@sed s/VERSION/$(VERSION)/g < $(srcdir)/$< | psql $(SQLTUTOR_DATABASE)
	@touch $@
