program Soal1_NilaiMahasiswa;
uses crt;

const
  Maks = 50;

type
  TStringNama = array[1..Maks] of string;

function HitungNilaiAkhir(setoran, i: integer): real;
begin
  HitungNilaiAkhir := setoran;
end;

var
  Nama: TStringNama;
  N, i, setoran,setoranakhir: integer;
  Total, RataRata, Tertinggi, Terendah: real;

begin
clrscr;
  repeat
    write('Masukkan jumlah nasabah (1-50): ');
    readln(N);
    if (N < 1) or (N > Maks) then
      writeln('Jumlah nasabah harus antara 1 sampai 50.');
  until (N >= 1) and (N <= Maks);

  for i := 1 to N do
  begin
    writeln;
    writeln('Data nasabah ke-', i);
    write('Nama: ');
    readln(Nama[i]);

    repeat
      write('Setoran : ');
      readln(setoran);
      if (setoran < 0) then
        writeln('Setoran harus di atas 0');
    until (setoran > 0);

    setoranakhir[i] := HitungNilaiAkhir(setoran)
  end;

  writeln;
  writeln('===== HASIL NILAI MAHASISWA =====');
  Total := 0;
  Tertinggi := setoranakhir[1];
  Terendah := setoranakhir[1];

  for i := 1 to N do
  begin
    writeln(Nama[i], ' | Setoran : ', setoranakhir[i]:0:2);

    Total := Total + setoranakhir[i];
    if setoranakhir[i] > Tertinggi then
      Tertinggi := setoranakhir[i];
    if setoranakhir[i] < Terendah then
      Terendah := setoranakhir[i];
  end;

  RataRata := Total / N;
  writeln;
  writeln('Rata-rata kelas : ', RataRata:0:2);
  writeln('Nilai tertinggi : ', Tertinggi:0:2);
  writeln('Nilai terendah  : ', Terendah:0:2);
  readln;
end.
