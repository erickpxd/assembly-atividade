set debuginfod enabled off
start
break *main+46
commands
silent
printf "loop check c=%d\n", *(int *)&v2
continue
end
break *main+96
commands
silent
printf "final a=%d b=%d c=%d eax=%d\n", *(int *)&v0, *(int *)&v1, *(int *)&v2, $eax
continue
end
continue
