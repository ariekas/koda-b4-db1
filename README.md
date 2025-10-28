# ERD sistem perpustakaan
Gambaran erd untuk sistem perpustakaan yang berisi fungsi untuk meminjam buku


## Preview
```mermaid
erDiagram
buku{
    string nama
    string penerbit
    string tahun_terbit
    string menulis
    string nomer_Seri
}

kategori{
    string nama
}

rak_buku {
    string nama
    int jumlah_buku
}

petugas {
    string nama
    string nomer_hp
    string alamat
}

peminjam{
    string nama_peminjang
    date tanggal_pinjam
    data tanggal_pengembalian
    string nama_petugas
}

buku}o--o{rak_buku : ditaruh
kategori|o--|{buku : memiliki
peminjam}|--|{buku : meminjam
petugas}|--|{peminjam : meminjamkan

```