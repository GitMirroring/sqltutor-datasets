SUBDIRS = data .

CLEANFILES = olympics_dataset.lock olympics.lock \
             sqlzoo_tt.lock \
             cs.olympics.lock \
             marathon.lock \
             cs.marathon.lock
EXTRA_DIST = olympics_dataset.sql  olympics.sql \
             sqlzoo_tt.sql \
             cs.olympics.sql \
             marathon.sql \
             cs.marathon.sql

all:

olympics_tables:
	cd $(srcdir)/data && $(MAKE) $(AM_MAKEFLAGS) install

install : olympics_tables $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
