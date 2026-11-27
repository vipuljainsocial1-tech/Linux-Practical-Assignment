#!/usr/bin/env bash
set -eu
export LC_ALL=C
employees=${1:?Usage: awk_cut_tasks.sh EMPLOYEES_CSV}
printf '%s\n' 'Names and departments'
cut -d, -f2,3 "$employees"
printf '\n%s\n' 'DevOps employees'
awk -F, '$3 == "DevOps"' "$employees"
printf '\n%s\n' 'Salaries above 40000'
awk -F, '$4 + 0 > 40000' "$employees"
printf '\n%s\n' 'Employees based in Bangalore'
awk -F, '$5 == "Bangalore"' "$employees"
printf '\n%s\n' 'Employees per department'
cut -d, -f3 "$employees" | sort | uniq -c
printf '\n%s\n' 'Highest-paid employee'
sort -t, -k4,4nr "$employees" | head -n 1
printf '\n%s\n' 'Salary order (ascending)'
sort -t, -k4,4n "$employees"
