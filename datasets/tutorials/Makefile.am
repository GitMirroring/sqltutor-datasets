CLEANFILES = cs.sqltutor.lock \
             en.olympics.lock \
             en.sqlzoo.lock
EXTRA_DIST = cs.sqltutor.sql \
             en.olympics.sql \
             en.sqlzoo.sql

install: $(CLEANFILES)

.sql.lock:
	psql  $(SQLTUTOR_DATABASE) < $<
	touch $@

