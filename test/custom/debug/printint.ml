let rec print_int_many n =
  if n < 0 then () else (print_int n; print_char 10; print_int_many (n - 1))
in print_int_many 999