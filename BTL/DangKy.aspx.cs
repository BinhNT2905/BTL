using System;
using System.Collections.Generic;

namespace BTL
{
    public partial class DangKy : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string user = txtUser.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string pass = txtPass.Text.Trim();

            // Nếu chưa có danh sách user trong Application thì tạo mới
            if (Application["UserList"] == null)
            {
                Application["UserList"] = new List<User>();
            }

            List<User> users = (List<User>)Application["UserList"];

            // Kiểm tra trùng username
            if (users.Exists(u => u.Username.Equals(user, StringComparison.OrdinalIgnoreCase)))
            {
                lblMsg.Text = "Tên đăng nhập đã tồn tại!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // Tạo user mới và thêm vào Application
            users.Add(new User
            {
                Username = user,
                Password = pass,
                Phone = phone,
                Role = "user"
            });;

            lblMsg.Text = "Đăng ký thành công! Bạn sẽ được chuyển sang trang đăng nhập sau vài giây...";
            lblMsg.ForeColor = System.Drawing.Color.Green;

            Application["UserList"] = users;

            // Dùng JavaScript để đợi 3 giây rồi chuyển trang
            string script = "setTimeout(function(){ window.location='DangNhap.aspx'; }, 3000);";
            ClientScript.RegisterStartupScript(this.GetType(), "RedirectScript", script, true);

        }
    }
}
