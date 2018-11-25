CLEANFILES = postgis_demo.lock
EXTRA_DIST = postgis_demo.sql

all:

install: $(CLEANFILES)

.sql.lock:
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
