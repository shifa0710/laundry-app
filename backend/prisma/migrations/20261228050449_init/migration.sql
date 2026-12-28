-- CreateEnum
CREATE TYPE "Role" AS ENUM ('ADMIN', 'PEGAWAI');

-- CreateEnum
CREATE TYPE "StatusAkun" AS ENUM ('AKTIF', 'NONAKTIF');

-- CreateEnum
CREATE TYPE "SatuanLayanan" AS ENUM ('KG', 'PCS');

-- CreateEnum
CREATE TYPE "StatusLayanan" AS ENUM ('TERSEDIA', 'NONAKTIF');

-- CreateEnum
CREATE TYPE "MetodePembayaran" AS ENUM ('TUNAI', 'QRIS', 'TRANSFER');

-- CreateEnum
CREATE TYPE "StatusPembayaran" AS ENUM ('LUNAS', 'BELUM_LUNAS');

-- CreateEnum
CREATE TYPE "StatusCucian" AS ENUM ('DITERIMA', 'DICUCI', 'DISETRIKA', 'SIAP_DIAMBIL', 'SELESAI');

-- CreateEnum
CREATE TYPE "StatusNotifWa" AS ENUM ('TERKIRIM', 'GAGAL');

-- CreateTable
CREATE TABLE "User" (
    "id" SERIAL NOT NULL,
    "nama" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "noWa" TEXT,
    "role" "Role" NOT NULL DEFAULT 'PEGAWAI',
    "status" "StatusAkun" NOT NULL DEFAULT 'AKTIF',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Pelanggan" (
    "id" SERIAL NOT NULL,
    "nama" TEXT NOT NULL,
    "noWa" TEXT NOT NULL,
    "email" TEXT,
    "alamat" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Pelanggan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Layanan" (
    "id" SERIAL NOT NULL,
    "nama" TEXT NOT NULL,
    "satuan" "SatuanLayanan" NOT NULL,
    "hargaSatuan" INTEGER NOT NULL,
    "estimasiHari" INTEGER NOT NULL,
    "status" "StatusLayanan" NOT NULL DEFAULT 'TERSEDIA',

    CONSTRAINT "Layanan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Transaksi" (
    "id" SERIAL NOT NULL,
    "kodeNota" TEXT NOT NULL,
    "pelangganId" INTEGER NOT NULL,
    "kasirId" INTEGER NOT NULL,
    "tanggalMasuk" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "estimasiSelesai" TIMESTAMP(3) NOT NULL,
    "catatan" TEXT,
    "metodePembayaran" "MetodePembayaran" NOT NULL,
    "statusPembayaran" "StatusPembayaran" NOT NULL DEFAULT 'BELUM_LUNAS',
    "statusCucian" "StatusCucian" NOT NULL DEFAULT 'DITERIMA',
    "totalHarga" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Transaksi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DetailTransaksi" (
    "id" SERIAL NOT NULL,
    "transaksiId" INTEGER NOT NULL,
    "layananId" INTEGER NOT NULL,
    "jumlah" DOUBLE PRECISION NOT NULL,
    "hargaSatuan" INTEGER NOT NULL,
    "subtotal" INTEGER NOT NULL,

    CONSTRAINT "DetailTransaksi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LogNotifikasiWa" (
    "id" SERIAL NOT NULL,
    "transaksiId" INTEGER NOT NULL,
    "noWa" TEXT NOT NULL,
    "pesan" TEXT NOT NULL,
    "status" "StatusNotifWa" NOT NULL,
    "dikirimPada" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "LogNotifikasiWa_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Transaksi_kodeNota_key" ON "Transaksi"("kodeNota");

-- AddForeignKey
ALTER TABLE "Transaksi" ADD CONSTRAINT "Transaksi_pelangganId_fkey" FOREIGN KEY ("pelangganId") REFERENCES "Pelanggan"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Transaksi" ADD CONSTRAINT "Transaksi_kasirId_fkey" FOREIGN KEY ("kasirId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DetailTransaksi" ADD CONSTRAINT "DetailTransaksi_transaksiId_fkey" FOREIGN KEY ("transaksiId") REFERENCES "Transaksi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "DetailTransaksi" ADD CONSTRAINT "DetailTransaksi_layananId_fkey" FOREIGN KEY ("layananId") REFERENCES "Layanan"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "LogNotifikasiWa" ADD CONSTRAINT "LogNotifikasiWa_transaksiId_fkey" FOREIGN KEY ("transaksiId") REFERENCES "Transaksi"("id") ON DELETE CASCADE ON UPDATE CASCADE;
