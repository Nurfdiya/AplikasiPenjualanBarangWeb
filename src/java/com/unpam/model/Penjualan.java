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
public class Penjualan {
    private String noFaktur, kodeBarang, idCustomer, metodePembayaran;
    private int qty;
    private String pesan;
    private final Koneksi koneksi = new Koneksi();

    // Getter dan Setter
    public String getNoFaktur() { return noFaktur; }
    public void setNoFaktur(String noFaktur) { this.noFaktur = noFaktur; }
    public String getKodeBarang() { return kodeBarang; }
    public void setKodeBarang(String kodeBarang) { this.kodeBarang = kodeBarang; }
    public String getIdCustomer() { return idCustomer; }
    public void setIdCustomer(String idCustomer) { this.idCustomer = idCustomer; }
    public String getMetodePembayaran() { return metodePembayaran; }
    public void setMetodePembayaran(String metodePembayaran) { this.metodePembayaran = metodePembayaran; }
    public int getQty() { return qty; }
    public void setQty(int qty) { this.qty = qty; }
    public String getPesan() { return pesan; }

    public boolean simpan() {
        boolean adaKesalahan = false;
        Connection connection;
        if ((connection = koneksi.getConnection()) != null) {
            String SQLStatemen = "INSERT INTO tb_penjualan (no_faktur, kode_barang, qty, id_customer, metode_pembayaran) VALUES (?,?,?,?,?)";
            try (PreparedStatement preparedStatement = connection.prepareStatement(SQLStatemen)) {
                preparedStatement.setString(1, noFaktur);
                preparedStatement.setString(2, kodeBarang);
                preparedStatement.setInt(3, qty);
                preparedStatement.setString(4, idCustomer);
                preparedStatement.setString(5, metodePembayaran);
                
                int jumlahSimpan = preparedStatement.executeUpdate();
                if (jumlahSimpan < 1) {
                    adaKesalahan = true;
                    pesan = "Gagal memproses faktur penjualan.";
                }
            } catch (SQLException ex) {
                adaKesalahan = true;
                pesan = "Transaksi Gagal! Pastikan Kode Barang & ID Customer terdaftar valid.\n" + ex;
            }
        } else {
            adaKesalahan = true;
            pesan = "Tidak dapat melakukan koneksi ke server\n" + koneksi.getPesanKesalahan();
        }
        return !adaKesalahan;
    }
}
