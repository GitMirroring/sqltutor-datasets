#                                               -*- Autoconf -*-
# Process this file with autoconf to produce a configure script.
#
AC_PREREQ(2.65)
AC_INIT([sqltutor-datasets], [3.01], [cepek@gnu.org])
AC_CONFIG_SRCDIR([.])
AC_CONFIG_HEADER([config.h])
AC_CONFIG_AUX_DIR([config.aux])

AM_INIT_AUTOMAKE

AC_PROG_CXX
AC_CHECK_LIB([pqxx], [main])
AC_SUBST(LIBPQXX_CFLAGS)
AC_SUBST(LIBPQXX_LIBS)

# Redirect stderr for sqltutor-installer.log
AC_SUBST([PSQL], ["psql 2>&1"])

# Output variables for the SQLtutor database
AC_SUBST([SQLTUTOR_DATABASE], [sqltutor])
AC_SUBST([SQLTUTOR_WWW_USER], [sqlquiz])
AC_SUBST([SQLTUTOR_PASSWORD], [sqlkrok])
AC_SUBST([SQLTUTOR_WWW_EXEC], [sqlexec])
AC_SUBST([SQLTUTOR_PASSEXEC], [sqlkrok])

AC_DEFINE_UNQUOTED([SQLTUTOR_DATABASE], [$SQLTUTOR_DATABASE], [SQLtutor database name])
AC_DEFINE_UNQUOTED([SQLTUTOR_WWW_USER], [$SQLTUTOR_WWW_USER], [SQLtutor web/cgi user name])
AC_DEFINE_UNQUOTED([SQLTUTOR_PASSWORD], [$SQLTUTOR_PASSWORD], [SQLtutor web/cgi user password])
AC_DEFINE_UNQUOTED([SQLTUTOR_WWW_EXEC], [$SQLTUTOR_WWW_EXEC], [SQLtutor user/sql user name])
AC_DEFINE_UNQUOTED([SQLTUTOR_PASSEXEC], [$SQLTUTOR_PASSEXEC], [SQLtutor user/sql user password])

AC_ARG_ENABLE([postgis],
          AC_HELP_STRING([--enable-postgis],
          [enable PostGIS spatial database extension for PostgreSQL [[default=no]]]))
AS_IF([test "x$enable_postgis" != "xyes"],
          [AC_SUBST([SQLTUTOR_OPTION_POSTGIS], [])],
          [AC_SUBST([SQLTUTOR_OPTION_POSTGIS], [postgis])])

AC_OUTPUT([Makefile
           version/Makefile
           datasets/Makefile
           datasets/polyglot/Makefile
           datasets/polyglot/twitter/Makefile
           datasets/en/Makefile
           datasets/en/bbc/Makefile
           datasets/en/buses/Makefile
           datasets/en/computer_store/Makefile
           datasets/en/countries/Makefile
           datasets/en/movies/Makefile
           datasets/en/nobel/Makefile
           datasets/en/olympics/Makefile
           datasets/en/olympics/data/Makefile
           datasets/en/suppliers/Makefile
           datasets/cs/Makefile
           datasets/cs/filmy/Makefile
           datasets/cs/letadla/Makefile
           datasets/cs/pracoviste/Makefile
           datasets/cs/premyslovci/Makefile
           datasets/cs/staty/Makefile
           datasets/cs/tramvaje/Makefile
           datasets/cs/unesco/Makefile
           datasets/cs/vodocty/Makefile
           datasets/de/Makefile
           datasets/de/literatur/Makefile
           datasets/de/wein/Makefile
           datasets/tutorials/Makefile

           datasets/postgis/Makefile
           datasets/postgis/en.postgis_demo/Makefile
           datasets/postgis/cs.postgis_demo/Makefile
           datasets/postgis/tutorials/Makefile

           tests/Makefile
           tests/answers/Makefile
          ])
