void main() {
  print("\n******** MENGGUNAKAN MULTIPLE CATCH ********\n");
  try {
    List<int> array = List.filled(9, 0);
    array[9] = 13; // penyebab exception (indeks ke-9 tidak ada, hanya 0–8)
    print("Elemen array indeks ke-9 adalah ${array[9]}");
    print("Pernyataan dalam blok try setelah bebas dari exception.");
  } on RangeError catch (e) {
    print(
      "RangeError: Anda mengakses array di luar indeks yang dideklarasikan.",
    );
    print("Detail error: $e");
  } on ArgumentError catch (e) {
    print("ArgumentError: Anda membuat array dengan ukuran yang salah.");
    print("Detail error: $e");
  } catch (e) {
    print("Exception umum: ${e.runtimeType} → $e");
  }
  print("\nPernyataan di luar blok try-catch.");
}

/// Array memiliki 9 elemen dengan indeks valid 0–8
/// Mencoba mengakses indeks ke-9 (padahal maksimum adalah 8).
/// Terjadi RangeError, yaitu error karena mengakses indeks di luar batas array.
/// Blok on ArgumentError dan catch (e) tidak dijalankan, karena error sudah ditangani sebelumnya.
///
/// Tidak ada error karena akses indeks valid, jadi blok try berjalan sampai selesai.
///
/// Apakah catch (e) harus di akhir?
/// Dart akan memeriksa blok on ... catch dari atas ke bawah.
/// Begitu satu blok cocok dengan jenis exception, blok lain tidak diperiksa lagi.
/// Karena catch (e) bersifat umum (menangkap semua exception), maka jika diletakkan di atas, semua error akan langsung tertangkap di sana, dan blok on RangeError / on ArgumentError tidak akan pernah dijalankan.
