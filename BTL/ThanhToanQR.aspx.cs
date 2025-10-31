using System;

namespace BTL
{
    public partial class ThanhToanQR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["ThongTinDonHang"] == null)
            {
                Response.Redirect("TrangChu.aspx");
                return;
            }

            if (!IsPostBack)
            {
                dynamic don = Session["ThongTinDonHang"];
                lblSoTien.Text = don.TongTien;

                // Gắn QR code thật (hoặc QR động từ VietQR)
                imgQR.ImageUrl = "~/pictures/QRVietcombank.png";
            }
        }

        protected void btnDaThanhToan_Click(object sender, EventArgs e)
        {
            // Xóa giỏ hàng
            Session["GioHang"] = null;
            Session["LastOrderSuccess"] = true;
            Session.Remove("ThongTinDonHang");
            Session.Remove("ThongTinThanhToan");


            // Chuyển sang trang xác nhận
            Response.Redirect("ThanhToanThanhCong.aspx");
        }

        protected void btnHuy_Click(object sender, EventArgs e)
        {
            // Hủy quay lại giỏ hàng
            Response.Redirect("ThanhToan.aspx");
        }
    }
}
