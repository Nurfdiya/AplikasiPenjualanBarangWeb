<%-- 
    Document   : index
    Created on : Jun 6, 2026, 2:15:37 PM
    Author     : acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <link href='style.css' rel='stylesheet' type='text/css' />
    <title>E-Commerce - Toko Nur Fadiya</title>
</head>
<body bgcolor="#f4f6f9">
<%
    // Menangkap parameter halaman yang diakses
    String pageParam = request.getParameter("page");
    if(pageParam == null) pageParam = "dashboard";

    // Navigasi Menu Samping (Sidebar) Terintegrasi Parameter
    String menu = "<br><b>Master Data</b><br>"
                + "<a href='index.jsp?page=barang'>Data Barang</a><br>"
                + "<a href='index.jsp?page=customer'>Data Customer</a><br>"
                + "<a href='#'>Data Supplier</a><br><br>"
                + "<b>Transaksi</b><br>"
                + "<a href='index.jsp?page=penjualan'>Penjualan Kasir</a><br>"
                + "<a href='#'>Stok Masuk</a><br><br>"
                + "<b>Laporan</b><br>"
                + "<a href='#'>Lap. Penjualan</a><br>"
                + "<a href='#'>Logout</a><br><br>";

    // Top Menu Navbar
    String topMenu = "<nav><ul>"
                   + "<li><a href='index.jsp?page=dashboard'>Dashboard</a></li>"
                   + "<li><a href='#'>Master Data</a>"
                   + "  <ul>"
                   + "    <li><a href='index.jsp?page=barang'>Data Barang</a></li>"
                   + "    <li><a href='index.jsp?page=customer'>Customer</a></li>"
                   + "  </ul>"
                   + "</li>"
                   + "<li><a href='#'>Transaksi</a>"
                   + "  <ul>"
                   + "    <li><a href='index.jsp?page=penjualan'>Penjualan</a></li>"
                   + "  </ul>"
                   + "</li>"
                   + "<li><a href='#'>Admin Panel</a></li>"
                   + "</ul></nav>";
%>

<center>
    <table width="85%" bgcolor="#ffffff" style="box-shadow: 0px 4px 20px rgba(0,0,0,0.1); border-radius: 8px; margin-top: 20px;">
        <tr>
            <td colspan="2" align="center" style="background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); color: white; border-radius: 8px 8px 0 0; padding: 20px;">
                <h2 style="margin: 0px; font-family: 'Segoe UI', sans-serif; letter-spacing: 1px;">SISTEM INFORMASI MANAJEMEN PENJUALAN</h2>
                <h1 style="margin: 5px 0px; font-family: 'Segoe UI', sans-serif; font-weight: 800;">TOKO NUR FADIYA</h1>
                <h4 style="margin: 0px; font-weight: 300; font-style: italic; opacity: 0.9;">Jl. Niaga Raya No. 45, Jakarta Selatan</h4>
            </td>
        </tr>
        
        <tr height="500">
            <td width="220" align="center" valign="top" bgcolor="#f8f9fa" style="border-right: 1px solid #e9ecef; padding: 15px;">
                <div id='menu'><%= menu %></div>
            </td>
            
            <td align="center" valign="top" style="padding: 20px;">
                <%= topMenu %>
                <br>
                <div style="text-align: left; width: 95%; font-family: 'Segoe UI', sans-serif; color: #333;">
                    
                    <% if(pageParam.equals("dashboard")) { %>
                        <h1>Selamat Datang di Toko Nur Fadiya</h1>
                        <p>Silakan pilih menu di samping untuk mulai memproses data barang, data pelanggan, atau melakukan transaksi kasir.</p>
                        <div style="display: flex; gap: 15px; margin-top: 30px;">
                            <div style="flex: 1; background: #e3f2fd; padding: 15px; border-radius: 6px; border-left: 5px solid #2196f3;">
                                <h3 style="margin:0 0 10px 0;">Total Produk</h3>
                                <p style="font-size: 24px; font-weight: bold; margin:0;">1,240 Item</p>
                            </div>
                            <div style="flex: 1; background: #e8f5e9; padding: 15px; border-radius: 6px; border-left: 5px solid #4caf50;">
                                <h3 style="margin:0 0 10px 0;">Transaksi Hari Ini</h3>
                                <p style="font-size: 24px; font-weight: bold; margin:0;">48 Nota</p>
                            </div>
                        </div>
                    
                    <% } else if(pageParam.equals("barang")) { %>
                        <jsp:include page="form_barang.jsp" />
                        
                    <% } else if(pageParam.equals("customer")) { %>
                        <jsp:include page="form_customer.jsp" />
                        
                    <% } else if(pageParam.equals("penjualan")) { %>
                        <jsp:include page="form_penjualan.jsp" />
                    <% } %>
                    
                </div>
            </td>
        </tr>
        
        <tr>
            <td colspan="2" align="center" bgcolor="#1e3c72" style="color: #ffffff; padding: 12px; border-radius: 0 0 8px 8px;">
                <small>Copyright &copy; 2026 <b>Toko Nur Fadiya</b>. All Rights Reserved.</small>
            </td>
        </tr>
    </table>
</center>
</body>
</html>