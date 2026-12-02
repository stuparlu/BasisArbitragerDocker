#!/usr/bin/env bash
# Host helper: forward the database container's unix socket to 127.0.0.1:5432 (DBeaver etc.; user basisarbitrager, db basisarbitrager, no password).
HERE="$(dirname "$(readlink -f "$0")")"
exec socat TCP-LISTEN:5432,bind=127.0.0.1,reuseaddr,fork UNIX-CONNECT:"$HERE/database/socket/.s.PGSQL.5432"
