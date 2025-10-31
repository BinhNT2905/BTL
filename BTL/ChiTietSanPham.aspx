<%@ Page Title="Chi Tiết Sản phẩm" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="ChiTietSanPham.aspx.cs" Inherits="BTL.ChiTietSanPham" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Chi Tiết Sản phẩm
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container">

        <!-- Thông báo -->
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Font-Bold="true"
            Style="display:block; margin-bottom:20px;"></asp:Label>

        <!-- Chi tiết sản phẩm -->
        <div id="productDetail" runat="server" visible="false" class="product-detail">

            <!-- Khối ảnh -->
            <div class="image-section">
                <img id="mainImage" runat="server" class="main-image" alt="Ảnh sản phẩm" />

                <!-- Gallery ảnh nhỏ -->
                <div id="thumbnailList" runat="server" class="thumb-gallery"></div>

                <script>
                    function changeMainImage(src, thumb) {
                        const mainImg = document.getElementById('<%= mainImage.ClientID %>');
                        if (mainImg) {
                            mainImg.src = src;
                        }
                        // Active border
                        document.querySelectorAll('.thumb-gallery img').forEach(img => img.classList.remove('active'));
                        if (thumb) thumb.classList.add('active');
                    }
                </script>
            </div>

            <!-- Thông tin -->
            <div class="info-section">
                <h1><asp:Label ID="lblTenSP" runat="server"></asp:Label></h1>

                <p class="price">
                    <asp:Label ID="lblGia" runat="server"></asp:Label>
                </p>

                <div class="description">
                    <p><strong>Mã SP:</strong> <asp:Label ID="lblMaSP" runat="server"></asp:Label></p>
                    <asp:Label ID="lblMoTa" runat="server"></asp:Label>
                </div>

                <div class="actions">
                    <label for="txtSoLuong">Số lượng:</label>
                    <asp:TextBox ID="txtSoLuong" runat="server" CssClass="quantity-input" Text="1" TextMode="Number" min="1" oninput="validSoLuong(this)" />

                </div>

                <div class="buttons">
                    <asp:Button ID="btnThemVaoGio" runat="server" CssClass="btn btn-cart" Text="🛒 Thêm vào giỏ hàng"
                        OnClick="btnThemVaoGio_Click" />
                    <asp:Button ID="btnMuaNgay" runat="server" CssClass="btn btn-buy" Text="⚡ Mua ngay"
                        OnClick="btnMuaNgay_Click" />
                </div>

                <a href="TrangChu.aspx" class="back-link">← Quay lại mua sắm</a>
                <!-- Ưu đãi và Chính sách -->
                <div class="uu-dai">
                    <h3>🎁 Ưu đãi dành cho bạn</h3>
                    <ul>
                        <li>✔️ Giảm <span class="hot">10%</span> khi thanh toán qua ví Momo.</li>
                        <li>✔️ Miễn phí giao hàng toàn quốc cho đơn từ 2500.000đ.</li>
                        <li>✔️ Tặng kèm túi vải cao cấp khi mua từ 2 sản phẩm trở lên.</li>
                    </ul>
                    <p class="policy">Xem thêm chi tiết tại <a href="#">chính sách ưu đãi</a>.</p>
                </div>

                <!-- Accordion chính sách mua hàng -->
                <div class="accordion">
                    <div class="accordion-item">
                        <div class="accordion-header" onclick="toggleAccordion(this)">
                            Chính sách bảo hành <span class="icon">▼</span>

                        </div>

                        <div class="accordion-content">
                            <p>✔️ Bảo hành 6 tháng đối với lỗi sản xuất.</p>
                            <p>✔️ Hỗ trợ đổi trả trong vòng 7 ngày nếu sản phẩm bị lỗi kỹ thuật.</p>
                        </div>
                    </div>

                    <div class="accordion-item">
                        <div class="accordion-header" onclick="toggleAccordion(this)">
                            Chính sách vận chuyển <span class="icon">▼</span>
                        </div>
                        <div class="accordion-content">
                            <p>🚚 Giao hàng nhanh 2–4 ngày làm việc toàn quốc.</p>
                            <p>🕒 Kiểm tra hàng trước khi thanh toán.</p>
                        </div>
                    </div>

                    <div class="accordion-item">
                        <div class="accordion-header" onclick="toggleAccordion(this)">
                            Hướng dẫn bảo quản <span class="icon">▼</span>
                        </div>
                        <div class="accordion-content">
                            <ul>
                                <li>Tránh tiếp xúc trực tiếp với nước, hóa chất, hoặc nơi ẩm thấp.</li>
                                <li>Bảo quản nơi khô ráo, thoáng mát, tránh ánh nắng trực tiếp.</li>
                                <li>Vệ sinh định kỳ bằng khăn mềm.</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
  <script>
      function toggleAccordion(button) {
          const item = button.parentElement;
          const content = item.querySelector(".accordion-content");
          const icon = button.querySelector(".icon");
          const isOpen = button.classList.contains("active");

          // Đóng tất cả accordion khác
          document.querySelectorAll(".accordion-header").forEach(h => {
              h.classList.remove("active");
              h.querySelector(".icon").textContent = "▼";
              const c = h.parentElement.querySelector(".accordion-content");
              c.style.maxHeight = null;
          });

          // Mở accordion được chọn
          if (!isOpen) {
              button.classList.add("active");
              icon.textContent = "▲";
              content.style.maxHeight = content.scrollHeight + "px";
          }
      }
  </script>


</asp:Content>
