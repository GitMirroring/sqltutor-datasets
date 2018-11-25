CLEANFILES = countries_data.lock \
             country_codes.lock \
             national_capitals.lock \
             un_regions.lock \
             countries_dataset.lock

EXTRA_DIST = countries_data.sql \
             country_codes.sql \
             national_capitals.sql \
             un_regions.sql \
             countries_dataset.sql

all :

install : $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
