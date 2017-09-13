CLEANFILES = postgis_demo.lock
EXTRA_DIST = postgis_demo.sql

all:

install: $(CLEANFILES)

.sql.lock:
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$< 
	@touch $@
