/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.unpam.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
/**
 *
 * @author acer
 */
public class Barang {
    private String kodeBarang, namaBarang, kategori;
    private int hargaBeli, hargaJual, stok;
    private String pesan;
    private final Koneksi koneksi = new Koneksi();

    // Getter dan Setter
    public String getKodeBarang() { return kodeBarang; }
    public void setKodeBarang(String kodeBarang) { this.kodeBarang = kodeBarang; }
    public String getNamaBarang() { return namaBarang; }
    public void setNamaBarang(String namaBarang) { this.namaBarang = namaBarang; }
    public String getKategori() { return kategori; }
    public void setKategori(String kategori) { this.kategori = kategori; }
    public int getHargaBeli() { return hargaBeli; }
    public void setHargaBeli(int hargaBeli) { this.hargaBeli = hargaBeli; }
    public int getHargaJual() { return hargaJual; }
    public void setHargaJual(int hargaJual) { this.hargaJual = hargaJual; }
    public int getStok() { return stok; }
    public void setStok(int stok) { this.stok = stok; }
    public String getPesan() { return pesan; }

    public boolean simpan() {
        boolean adaKesalahan = false;
        Connection connection;
        if ((connection = koneksi.getConnection()) != null) {
            String SQLStatemen = "INSERT INTO tb_barang (kode_barang, nama_barang, kategori, harga_beli, harga_jual, stok) VALUES (?,?,?,?,?,?)";
            try (PreparedStatement preparedStatement = connection.prepareStatement(SQLStatemen)) {
                preparedStatement.setString(1, kodeBarang);
                preparedStatement.setString(2, namaBarang);
                preparedStatement.setString(3, kategori);
                preparedStatement.setInt(4, hargaBeli);
                preparedStatement.setInt(5, hargaJual);
                preparedStatement.setInt(6, stok);
                
                int jumlahSimpan = preparedStatement.executeUpdate();
                if (jumlahSimpan < 1) {
                    adaKesalahan = true;
                    pesan = "Gagal menyimpan data barang.";
                }
            } catch (SQLException ex) {
                adaKesalahan = true;
                pesan = "Tidak dapat membuka tabel tb_barang\n" + ex;
            }
        } else {
            adaKesalahan = true;
            pesan = "Tidak dapat melakukan koneksi ke server\n" + koneksi.getPesanKesalahan();
        }
        return !adaKesalahan;
    }
}
