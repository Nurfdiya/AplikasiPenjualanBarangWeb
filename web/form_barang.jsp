<%-- 
    Document   : form_barang
    Created on : Jun 6, 2026, 2:46:40 PM
    Author     : acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="form-container">
    <h2>[Master] Input Data Barang Dagang</h2>
    <hr><br>
    <form action="#" method="POST">
        <table width="100%" cellpadding="8">
            <tr>
                <td width="25%">Kode Barang</td>
                <td><input type="text" name="kode_barang" class="input-control" placeholder="Contoh: BRG-001" required></td>
            </tr>
            <tr>
                <td>Nama Barang</td>
                <td><input type="text" name="nama_barang" class="input-control" placeholder="Nama Produk Lengkap" required></td>
            </tr>
            <tr>
                <td>Kategori</td>
                <td>
                    <select name="kategori" class="input-control">
                        <option value="Sembako">Sembako</option>
                        <option value="Elektronik">Elektronik</option>
                        <option value="Pakaian">Pakaian</option>
                        <option value="Kosmetik">Kosmetik</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>Harga Beli (Rp)</td>
                <td><input type="number" name="harga_beli" class="input-control" required></td>
            </tr>
            <tr>
                <td>Harga Jual (Rp)</td>
                <td><input type="number" name="harga_jual" class="input-control" required></td>
            </tr>
            <tr>
                <td>Stok Awal</td>
                <td><input type="number" name="stok" class="input-control" width="50" required></td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <input type="submit" value="Simpan Barang" class="btn btn-primary">
                    <input type="reset" value="Batal" class="btn btn-danger">
                </td>
            </tr>
        </table>
    </form>
</div>