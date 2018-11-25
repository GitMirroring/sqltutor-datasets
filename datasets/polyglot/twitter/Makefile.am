CLEANFILES = twitter-create.lock  twitter-tutor.lock
EXTRA_DIST = twitter-create.sql   twitter-tutor.sql

all :

install : $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
