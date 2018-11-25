CLEANFILES = olympics_tables.lock \
             olympics_country_codes.lock \
             olympics_sports.lock \
             olympics_games.lock \
             olympics_1896_athens.lock \
             olympics_1900_paris.lock \
             olympics_2006_turin.lock \
             olympics_beach_volleyball.lock \
             olympics_marathon.lock \
             olympics_skiing.lock \
             olympics_swimming.lock \
             olympics_table_tennis.lock \
             olympics_taekwondo.lock

EXTRA_DIST = olympics_tables.sql \
             olympics_country_codes.sql \
             olympics_sports.sql \
             olympics_games.sql \
             olympics_1896_athens.sql \
             olympics_1900_paris.sql \
             olympics_2006_turin.sql \
             olympics_beach_volleyball.sql \
             olympics_marathon.sql \
             olympics_skiing.sql \
             olympics_swimming.sql \
             olympics_table_tennis.sql \
             olympics_taekwondo.sql

all:

install : $(CLEANFILES)

.sql.lock :
	$(PSQL) $(SQLTUTOR_DATABASE) < $(srcdir)/$<
	@touch $@
