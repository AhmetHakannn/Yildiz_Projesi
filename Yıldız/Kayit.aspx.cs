using System;
using System.Data.SqlClient;
using System.Configuration;

namespace Yıldız
{
    public partial class Kayit : System.Web.UI.Page
    {
        string cnnString = ConfigurationManager.ConnectionStrings["YıldızBaglantisi"].ConnectionString;

        protected void btnKayit_Click(object sender, EventArgs e)
        {
            using (SqlConnection baglanti = new SqlConnection(cnnString))
            {
                string sql = "INSERT INTO Musteriler (AdSoyad, Eposta, Sifre, Adres) VALUES (@ad, @mail, @pass, @adres)";
                SqlCommand komut = new SqlCommand(sql, baglanti);
                komut.Parameters.AddWithValue("@ad", txtAd.Text);
                komut.Parameters.AddWithValue("@mail", txtMail.Text);
                komut.Parameters.AddWithValue("@pass", txtSifre.Text);
                komut.Parameters.AddWithValue("@adres", txtAdres.Text);

                baglanti.Open();
                try
                {
                    komut.ExecuteNonQuery();
                    Response.Write("<script>alert('Kaydınız başarıyla oluşturuldu! Giriş yapabilirsiniz.'); window.location='MusteriGiris.aspx';</script>");
                }
                catch
                {
                    Response.Write("<script>alert('Bu e-posta adresi zaten kayıtlı!');</script>");
                }
            }
        }
    }
}