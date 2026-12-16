# Arrays and loops

[Topic index](README.md) · Lessons 46–47

An array holds several values. A loop applies the same action to each one. Use this pattern when monitoring several directories.

~~~bash
paths=("/var/www/html" "/var/log/nginx" "/var/log")
paths+=("/tmp/example folder")
printf 'Paths: %s\n' "${#paths[@]}"
for path in "${paths[@]}"; do
  if [[ -d "$path" ]]; then
    printf 'Found %s\n' "$path"
  else
    printf 'Missing %s\n' "$path"
  fi
done
~~~

Expect four results. The last path stays together because `"${paths[@]}"` expands each entry as one quoted argument. Bash starts indexing at zero, so `${paths[0]}` is the website directory.

**Practice.** Replace the first print inside the loop with `du -sh -- "$path"`. This measures directory size. Read permission errors carefully because a partial result can underestimate usage. The Nginx logs are already inside `/var/log`, so adding both figures would double-count data.
