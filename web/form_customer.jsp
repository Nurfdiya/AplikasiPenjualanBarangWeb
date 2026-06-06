<%-- 
    Document   : form_customer
    Created on : Jun 6, 2026, 2:47:02 PM
    Author     : acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="form-container">
    <h2>[Master] Data Customer / Pelanggan</h2>
    <hr><br>
    <form action="#" method="POST">
        <table width="100%" cellpadding="8">
            <tr>
                <td width="25%">ID Customer</td>
                <td><input type="text" name="id_customer" class="input-control" value="CUST-0023" readonly style="background: #e9ecef;"></td>
            </tr>
            <tr>
                <td>Nama Lengkap</td>
                <td><input type="text" name="nama_customer" class="input-control" required></td>
            </tr>
            <tr>
                <td>Jenis Kelamin</td>
                <td>
                    <input type="radio" name="jk" value="L"> Laki-laki &nbsp;
                    <input type="radio" name="jk" value="P"> Perempuan
                </td>
            </tr>
            <tr>
                <td>No. Telepon / WA</td>
                <td><input type="tel" name="telepon" class="input-control" required></td>
            </tr>
            <tr>
                <td>Alamat Rumah</td>
                <td><textarea name="alamat" class="input-control" rows="3" required></textarea></td>
            </tr>
            <tr>
                <td>Tipe Member</td>
                <td>
                    <select name="tipe_member" class="input-control">
                        <option value="Reguler">Reguler</option>
                        <option value="Silver">Silver (Diskon 5%)</option>
                        <option value="Gold">Gold (Diskon 10%)</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <input type="submit" value="Daftarkan Customer" class="btn btn-primary">
                </td>
            </tr>
        </table>
    </form>
</div>