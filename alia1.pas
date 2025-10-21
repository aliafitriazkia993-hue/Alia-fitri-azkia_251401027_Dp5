program TokoKelontong;
uses crt;
var 
   jMinyak, jBeras, jGula, jKecap, jTelur: integer;
   HargaMinyak, HargaBeras, HargaGula, HargaKecap, HargaTelur: real;
   total_harga_sebelum, total_harga_akhir, pajak, potongan_pembelian_besar, potongan_pembayaran: real;
   is_member:char;
   metode_pembayaran:integer;
   status_pelanggan, jenis_pembayaran:string;
begin 
clrscr;
    
    HargaMinyak := 20000;
    HargaBeras:= 25000;
    HargaGula := 18000;
    HargaKecap := 15000;
    HargaTelur := 3000;

    
    writeln('Daftar Harga Barang');
    
     writeln ('1.Minyak = Rp 20000');
     writeln('2.Beras = Rp 25000');
     writeln('3.Gula = Rp 18000');
     writeln('4.Kecap = Rp 15000');
     writeln('5.Telur = Rp 3000');
     writeln;

     
     writeln;
     writeln('Masukkan jumlah pembelian:');
     write('jMinyak: ');
     readln(jMinyak);
     write('jBeras: ');
     readln(jBeras);
     write('jGula: ');
     readln(jGula);
     write('jKecap: ');
     readln(jKecap);
     write('jTelur: ');
     readln (jTelur);

     total_harga_sebelum:= (HargaMinyak*jMinyak)+(HargaBeras*jBeras)+(HargaGula*jGula)+(HargaKecap*jKecap)+(HargaTelur*jTelur);
     writeln;
     writeln('Apakah pelanggan adalah member? (Y/T): ');
     readln(is_member);
      if (upcase(is_member)= 'Y') then 
      begin 
        status_pelanggan:= 'Member';
        pajak :=0; 
      end
      else 
      begin 
         status_pelanggan :='Bukan Member';
         pajak := total_harga_sebelum * 0.10;
      end;

      
        potongan_pembelian_besar := 0;
      if (total_harga_sebelum > 200000)then 
      begin 
      potongan_pembelian_besar := 15000;
      end;

      
      writeln;
      writeln('pilih metode pembayaran: ');
      writeln('1.QRIS');
      writeln('2.Debit');
      writeln('3.Tunai');
      write('Masukkan pilihan (1-3): ');
      readln (metode_pembayaran);
         
         case metode_pembayaran of 
         1:
          begin 
           potongan_pembayaran:= 10000;
           jenis_pembayaran := 'QRIS';
          end;
         2:
           begin 
            potongan_pembayaran:= 15000;
            jenis_pembayaran:= 'Debit';
           end;
         3:
           begin 
            potongan_pembayaran:= 5000;
            jenis_pembayaran:= 'Tunai';
           end;
         end;


         //Hitung total harga akhir 
         total_harga_akhir:= total_harga_sebelum-potongan_pembelian_besar-potongan_pembayaran+pajak;
         clrscr;
         writeln;
         writeln('Ringkasan Belanja');
         
         writeln('1.Daftar harga barang');
         writeln('Minyak :Rp ',HargaMinyak:0:0);
         writeln('Beras :Rp ',HargaBeras:0:0);
         writeln('Gula :Rp ',HargaGula:0:0);
         writeln('Kecap :Rp ',HargaKecap:0:0);
         writeln('Telur :Rp ',HargaTelur:0:0);
         writeln;

         
         writeln('2.Total harga sebelum potongan dan pajak: Rp ', total_harga_sebelum:0:0);

          
         writeln('4.Status pelanggan : ',status_pelanggan);
         if (upcase(is_member)<>'Y')then 
         begin 
           writeln ('pajak(10%): +Rp',pajak:0:0);
         end;

         
         if (total_harga_sebelum > 200000) then 
         begin 
         writeln('potongan Belanja (> Rp200.000): -Rp', potongan_pembelian_besar:0:0);
         end;

          
         writeln('5.Jenis metode pembayaran: ',jenis_pembayaran);
         writeln('potongan metode pembayaran : -Rp ', potongan_pembayaran:0:0);
         writeln;

        
         writeln('3.Total harga akhir :Rp ', total_harga_akhir:0:0);
         writeln;

         readln;
         end.
         
