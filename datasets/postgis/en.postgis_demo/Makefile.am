CLEANFILES = postgis_demo_data.lock postgis_demo_dataset.lock postgis_demo.lock
EXTRA_DIST = postgis_demo_data.sql  postgis_demo_dataset.sql  postgis_demo.sql

all:

install: $(CLEANFILES)

.sql.lock:
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
