#!/bin/bash
INSTANCE=ramgres1
VERSION=12
SAVEFILE=ramgres1.txz

set -e
DATA=/dev/shm/$INSTANCE
/usr/lib/postgresql/$VERSION/bin/pg_ctl -D $DATA -m smart stop
tar -I "xz -0" -cf $SAVEFILE -C $DATA .
rm -rf $DATA
