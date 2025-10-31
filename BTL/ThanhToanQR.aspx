<%@ Page Title="Thanh Toán Chuyển Khoản" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="ThanhToanQR.aspx.cs" Inherits="BTL.ThanhToanQR" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Thanh Toán Chuyển Khoản
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<style>
.qr-container {
    max-width: 600px;
    margin: 50px auto;
    text-align: center;
    background: #fff;
    border-radius: 10px;
    padding: 30px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}
.qr-container h2 {
    color: #28a745;
    margin-bottom: 15px;
}
.qr-container p {
    font-size: 16px;
    margin: 6px 0;
}
.btn {
    display: inline-block;
    padding: 12px 28px;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    margin-top: 20px;
}
.btn-success {
    background-color: #28a745;
    color: #fff;
}
.btn-success:hover {
    background-color: #1e7e34;
}
.btn-cancel {
    background-color: #ccc;
    color: #000;
    margin-left: 10px;
}
</style>

<div class="qr-container">
    <h2>Quét Mã QR Để Thanh Toán</h2>

    <asp:Image ID="imgQR" runat="server" Width="250" Height="250" />
    <p>Ngân hàng: <strong>Vietcombank</strong></p>
    <p>Chủ tài khoản: <strong>Nguyễn Thanh Bình</strong></p>
    <p>Số tiền: <asp:Label ID="lblSoTien" runat="server"></asp:Label> ₫</p>

    <asp:Button ID="btnDaThanhToan" runat="server" Text="Tôi đã thanh toán" CssClass="btn btn-success"
        OnClick="btnDaThanhToan_Click" />
    <asp:Button ID="btnHuy" runat="server" Text="Hủy" CssClass="btn btn-cancel"
        OnClick="btnHuy_Click" />
</div>
    <script>
        let seconds = 60;
        let countdownElement = document.createElement("div");
        countdownElement.style.fontSize = "18px";
        countdownElement.style.color = "#d62b70";
        countdownElement.innerHTML = "Vui lòng thanh toán trong <b id='count'>60</b> giây.";
        document.querySelector(".qr-container").appendChild(countdownElement);

        let timer = setInterval(() => {
            seconds--;
            document.getElementById("count").textContent = seconds;
            if (seconds <= 0) {
                clearInterval(timer);
                window.location.href = "ThanhToan.aspx"; // quay lại trang thanh toán
            }
        }, 1000);
    </script>


</asp:Content>
