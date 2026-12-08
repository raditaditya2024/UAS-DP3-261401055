program tiga;
uses crt;
function Hitungbunga(saldo:longint):longint;
begin
    if saldo >= 100000 then
    begin
        saldo := saldo * 0.5;
    end
    else
    begin
        saldo := saldo * 0.2;
    end;
end;

procedure TampilSaldoAkhir(nama: string; saldo, bunga: longint);
begin
    writeln('masukan nama :');
    readln(nama);
    writeln('masukan saldo :');
    readln(saldo);

    bunga := saldo + hitungbunga(saldo);

    writeln('total bunga : ', bunga);
end;
 begin
TampilSaldoAkhir;
 end.
