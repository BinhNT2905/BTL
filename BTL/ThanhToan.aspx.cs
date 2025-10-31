using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;

namespace BTL
{
    public partial class ThanhToan : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CurrentUser"] == null)
            {
                Response.Redirect("DangNhap.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadCartSummary();
                if (Session["ThongTinThanhToan"] != null)
                {
                    dynamic info = Session["ThongTinThanhToan"];
                    txtHoTen.Text = info.HoTen;
                    txtDienThoai.Text = info.DienThoai;
                    txtDiaChi.Text = info.DiaChi;
                    rblPhuongThuc.SelectedValue = info.PhuongThuc;
                }
            }
        }

        private void LoadCartSummary()
        {
            var dt = Session["GioHang"] as System.Data.DataTable;

            if (dt == null || dt.Rows.Count == 0)
            {
                Response.Redirect("GioHang.aspx");
                return;
            }

            int soSP = dt.AsEnumerable().Sum(row => Convert.ToInt32(row["SoLuong"]));
            decimal tamTinh = dt.AsEnumerable().Sum(row => Convert.ToDecimal(row["ThanhTien"]));
            decimal phiShip = 30000;
            decimal tong = tamTinh + phiShip;

            lblSoSanPham.Text = soSP.ToString();
            lblTamTinh.Text = tamTinh.ToString("#,##0") + "₫";
            lblTongCong.Text = tong.ToString("#,##0") + "₫";
}


        protected void btnHoanTat_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtHoTen.Text) ||
                string.IsNullOrWhiteSpace(txtDiaChi.Text) ||
                string.IsNullOrWhiteSpace(txtDienThoai.Text))
            {
                lblMessage.Text = "Vui lòng nhập đầy đủ thông tin giao hàng!";
                return;
            }

            var phuongThuc = rblPhuongThuc.SelectedValue;

            if (phuongThuc == "Transfer")
            {
                // Lưu thông tin đơn hàng tạm vào Session
                Session["ThongTinDonHang"] = new
                {
                    HoTen = txtHoTen.Text.Trim(),
                    DienThoai = txtDienThoai.Text.Trim(),
                    DiaChi = txtDiaChi.Text.Trim(),
                    TongTien = lblTongCong.Text
                };
                Session["ThongTinDonHang"] = new
                {
                    TongTien = lblTongCong.Text
                };

                // Chuyển sang trang QR
                Response.Redirect("ThanhToanQR.aspx");
            }
            else
            {
                // Thanh toán COD
                Session["LastOrderSuccess"] = true;
                Session["GioHang"] = null;
                Response.Redirect("ThanhToanThanhCong.aspx");
            }
        }

    }
}
