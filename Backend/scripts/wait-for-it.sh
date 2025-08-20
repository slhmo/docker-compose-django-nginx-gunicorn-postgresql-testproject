#!/usr/bin/env bash

host="$1"
port="$2"
shift 2
cmd="$@"

>&2 echo "Waiting for $host:$port..."
while ! nc -w 1 "$host" "$port" < /dev/null; do
  sleep 1
done


>&2 echo "$host:$port is up - executing command"
exec $cmd