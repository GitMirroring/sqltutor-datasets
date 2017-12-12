CLEANFILES = wein-create.lock  wein-tutor.lock
EXTRA_DIST = wein-create.sql   wein-tutor.sql

all :

install : $(CLEANFILES)

.sql.lock :
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
