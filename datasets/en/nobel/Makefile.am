CLEANFILES = nobel_data.lock nobel_dataset.lock nobel.lock \
             cs.nobel.lock   cs.nobel_data.lock
EXTRA_DIST = nobel_data.sql  nobel_dataset.sql  nobel.sql \
             cs.nobel.sql    cs.nobel_data.sql

all :

install : $(CLEANFILES)

cs.nobel.lock : nobel.lock nobel_data.lock

cs.nobel_data.lock : cs.nobel.lock

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
