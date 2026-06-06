<%-- 
    Document   : form_penjualan
    Created on : Jun 6, 2026, 2:47:26 PM
    Author     : acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="form-container" style="background: #fffdf5; border: 1px solid #ffeeba;">
    <h2 style="color: #856404;">[Transaksi] Kasir Penjualan Barang</h2>
    <hr style="border-top: 1px solid #ffeeba;"><br>
    <form action="#" method="POST">
        <table width="100%" cellpadding="8">
            <tr>
                <td width="25%">No. Faktur / Nota</td>
                <td><input type="text" name="no_faktur" class="input-control" value="INV-20260606-01" readonly style="background: #e9ecef; font-weight: bold;"></td>
            </tr>
            <tr>
                <td>Pilih Produk</td>
                <td>
                    <select name="kode_barang" class="input-control">
                        <option value="">-- Pilih Barang Dagang --</option>
                        <option value="BRG01">Beras Premium 5kg - Rp65.000</option>
                        <option value="BRG02">Minyak Goreng 2L - Rp34.000</option>
                        <option value="BRG03">Gula Pasir 1kg - Rp16.000</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>Jumlah Beli (Qty)</td>
                <td><input type="number" name="qty" class="input-control" value="1" min="1" required></td>
            </tr>
            <tr>
                <td>Pilih Customer</td>
                <td>
                    <select name="id_customer" class="input-control">
                        <option value="Umum">Non-Member (Umum)</option>
                        <option value="CUST01">Nur Fadiya (Gold)</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>Metode Pembayaran</td>
                <td>
                    <select name="metode" class="input-control">
                        <option value="Tunai">Tunai / Cash</option>
                        <option value="Transfer">Transfer Bank</option>
                        <option value="QRIS">QRIS / E-Wallet</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <input type="submit" value="Proses Cetak Nota" class="btn btn-success" style="background-color: #28a745; border-color: #28a745;">
                    <input type="button" value="+ Tambah Item" class="btn btn-primary" style="background-color: #17a2b8; border-color: #17a2b8;">
                </td>
            </tr>
        </table>
    </form>
</div>