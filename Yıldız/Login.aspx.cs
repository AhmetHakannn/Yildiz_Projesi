using System;
using System.Data.SqlClient;
using System.Configuration;

namespace Yıldız
{
    public partial class Login : System.Web.UI.Page
    {
        string cnnString = ConfigurationManager.ConnectionStrings["YıldızBaglantisi"].ConnectionString;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection baglanti = new SqlConnection(cnnString))
            {
                // SQL sorgusuyla yöneticiyi kontrol ediyoruz
                string sql = "SELECT COUNT(*) FROM Yonetici WHERE KullaniciAdi=@u AND Sifre=@p";
                SqlCommand komut = new SqlCommand(sql, baglanti);
                komut.Parameters.AddWithValue("@u", txtUser.Text);
                komut.Parameters.AddWithValue("@p", txtPass.Text);

                baglanti.Open();
                int sonuc = (int)komut.ExecuteScalar();

                if (sonuc > 0)
                {
                    // Giriş başarılıysa Session oluştur ve yönlendir
                    Session["AdminGiris"] = txtUser.Text;
                    Response.Redirect("Yonetim.aspx");
                }
                else
                {
                    lblHata.Text = "Hatalı kullanıcı adı veya şifre!";
                }
            }
        }
    }
}