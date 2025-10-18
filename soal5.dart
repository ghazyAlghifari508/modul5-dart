class CreateExceptionHandling implements Exception {
  final String pesan;
  final int? bilangan;
  CreateExceptionHandling(this.pesan, [this.bilangan]);
  @override
  String toString() {
    return "Exception: $pesan, Bilangan = ${bilangan ?? 'null'}";
  }
}

class TryExceptionHandling {
  static int hitungFaktorial(int n) {
    if (n < 0) {
      throw CreateExceptionHandling("Bilangan tidak boleh negatif", n);
    }
    int hasil = 1;
    for (int i = n; i >= 1; i--) {
      hasil *= i;
    }
    return hasil;
  }
}

void main() {
  print("\n******** MEMBUAT CLASS EXCEPTION SENDIRI ********\n");
  try {
    print("Pada saat menghitung 5!");
    print("Hasil = ${TryExceptionHandling.hitungFaktorial(5)}");
    print("\nPada saat menghitung -5!");
    print("Hasil = ${TryExceptionHandling.hitungFaktorial(-5)}");
  } catch (e, s) {
    print("Terjadi Exception: $e");
    print("Detail Stack Trace:\n$s");
  }
}

/// Program pertama-tama menjalankan perintah untuk menghitung faktorial angka positif (5) dan berhasil mendapatkan hasil 120.
/// Kemudian, program mencoba menghitung faktorial angka negatif (–5). Karena angka negatif tidak boleh diproses dalam perhitungan faktorial, program melempar exception khusus yang telah dibuat dengan kelas CreateExceptionHandling.
/// Exception tersebut ditangkap oleh blok catch, sehingga program tidak terhenti dan dapat menampilkan pesan kesalahan secara terkontrol.
/// Setelah exception ditangkap, program juga menampilkan informasi detail berupa jejak kesalahan (stack trace) untuk membantu mengetahui sumber error di dalam kode.
///
/// catch (e, s) berfungsi untuk menangkap dua informasi penting ketika terjadi error:
/// e adalah objek exception, yaitu pesan atau jenis kesalahan yang terjadi.
/// s adalah stack trace, yaitu informasi tentang di mana kesalahan terjadi di dalam kode (termasuk nama file dan nomor baris).
