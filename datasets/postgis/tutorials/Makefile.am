CLEANFILES = en.postgis_demo.lock \
             cs.postgis_demo.lock

EXTRA_DIST = en.postgis_demo.sql \
             cs.postgis_demo.sql

install: $(CLEANFILES)

.sql.lock:
	$(PSQL)  $(SQLTUTOR_DATABASE) < $<
	touch $@
