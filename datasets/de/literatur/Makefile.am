CLEANFILES = lit-create.lock  lit-tutor.lock
EXTRA_DIST = lit-create.sql   lit-tutor.sql

all :

install : $(CLEANFILES)

.sql.lock :
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
