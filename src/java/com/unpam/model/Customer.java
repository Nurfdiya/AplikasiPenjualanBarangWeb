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
public class Customer {
    private String idCustomer, namaCustomer, jk, telepon, alamat, tipeMember;
    private String pesan;
    private final Koneksi koneksi = new Koneksi();

    // Getter dan Setter
    public String getIdCustomer() { return idCustomer; }
    public void setIdCustomer(String idCustomer) { this.idCustomer = idCustomer; }
    public String getNamaCustomer() { return namaCustomer; }
    public void setNamaCustomer(String namaCustomer) { this.namaCustomer = namaCustomer; }
    public String getJk() { return jk; }
    public void setJk(String jk) { this.jk = jk; }
    public String getTelepon() { return telepon; }
    public void setTelepon(String telepon) { this.telepon = telepon; }
    public String getAlamat() { return alamat; }
    public void setAlamat(String alamat) { this.alamat = alamat; }
    public String getTipeMember() { return tipeMember; }
    public void setTipeMember(String tipeMember) { this.tipeMember = tipeMember; }
    public String getPesan() { return pesan; }

    public boolean simpan() {
        boolean adaKesalahan = false;
        Connection connection;
        if ((connection = koneksi.getConnection()) != null) {
            String SQLStatemen = "INSERT INTO tb_customer (id_customer, nama_customer, jk, telepon, alamat, tipe_member) VALUES (?,?,?,?,?,?)";
            try (PreparedStatement preparedStatement = connection.prepareStatement(SQLStatemen)) {
                preparedStatement.setString(1, idCustomer);
                preparedStatement.setString(2, namaCustomer);
                preparedStatement.setString(3, jk);
                preparedStatement.setString(4, telepon);
                preparedStatement.setString(5, alamat);
                preparedStatement.setString(6, tipeMember);
                
                int jumlahSimpan = preparedStatement.executeUpdate();
                if (jumlahSimpan < 1) {
                    adaKesalahan = true;
                    pesan = "Gagal mendaftarkan customer.";
                }
            } catch (SQLException ex) {
                adaKesalahan = true;
                pesan = "Tidak dapat membuka tabel tb_customer\n" + ex;
            }
        } else {
            adaKesalahan = true;
            pesan = "Tidak dapat melakukan koneksi ke server\n" + koneksi.getPesanKesalahan();
        }
        return !adaKesalahan;
    }
}
