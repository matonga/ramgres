#!/bin/bash
INSTANCE=ramgres1
VERSION=12
PORT=5444

set -e
DATA=/dev/shm/$INSTANCE
mkdir $DATA
/usr/lib/postgresql/$VERSION/bin/pg_ctl -D $DATA initdb
/usr/lib/postgresql/$VERSION/bin/pg_ctl -D $DATA -l $DATA/ramgres.log -o '-F -p'$PORT' -cunix_socket_directories=/dev/shm/ramgres1' start
