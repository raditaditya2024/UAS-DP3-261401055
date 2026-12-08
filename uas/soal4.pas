program empat;
uses crt;
type
Tnasabah = record
NoRek, Nama: string; 
SaldoAwal, Setoran, SaldoAkhir: array[1..30] of longint;
end;

var 
nasabah : Tnasabah;
n,i : integer;

begin
writeln('masukan berapa nasabah');
readln(n);

for i := 1 to n do
begin
writeln('masukan nama nasabah');
readln(nasabah[i].Nama);
writeln('masukan no rek');
readln(nasabah[i].NoRek);
writeln('masukan saldo awal');
readln(nasabah[i].SaldoAwal);
writeln('masukan setoran');
readln(nasabah[i].Setoran);
end;

nasabah[i].SaldoAkhir = nasabah[i].SaldoAwal + nasabah[i].Setoran;

writeln('saldo akhir = ', nasabah.SaldoAkhir);
end.

