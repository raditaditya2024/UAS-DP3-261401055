program satu;
uses crt;
var

n,i,total : integer;

begin
    repeat
    write('Masukkan N (1-100): ');
    readln(n);
    if (n < 1) or (n > 100) then
      writeln('Masukan nilai 1-100');
  until (n >= 1) and (n <= 100);

  total := 0;
  for i := 1 to n do
    if (i mod 2 = 0) and (i mod 4 <> 0)then
      total := total + i ;
  writeln;
  writeln('total = ', total);
end.