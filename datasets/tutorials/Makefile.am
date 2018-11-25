CLEANFILES = cs.sqltutor.lock \
             de.sqltutor.lock \
             en.sqltutor.lock \
             en.sqlzoo.lock
EXTRA_DIST = cs.sqltutor.sql \
             de.sqltutor.sql \
             en.sqltutor.sql \
             en.sqlzoo.sql

install: $(CLEANFILES)

.sql.lock:
	$(PSQL)  $(SQLTUTOR_DATABASE) < $<
	touch $@
