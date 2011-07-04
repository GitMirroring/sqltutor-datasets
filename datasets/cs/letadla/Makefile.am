CLEANFILES = ciselnik_letadel.lock    \
             dopravni_letadla.lock    \
             letecke_spolecnosti.lock \
             letadla_dataset.lock     \
             letadla.lock

EXTRA_DIST = ciselnik_letadel.sql     \
             dopravni_letadla.sql     \
             letecke_spolecnosti.sql  \
             letadla_dataset.sql      \
             letadla.sql

all :

install : $(CLEANFILES)

.sql.lock :
	psql $(SQLTUTOR_DATABASE) < $(srcdir)/$< 
	@touch $@




