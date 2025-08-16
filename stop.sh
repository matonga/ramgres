#!/bin/bash
INSTANCE=ramgres1
VERSION=12

set -e
DATA=/dev/shm/$INSTANCE
/usr/lib/postgresql/$VERSION/bin/pg_ctl -D $DATA -m immediate stop
rm -rf /dev/shm/$INSTANCE
