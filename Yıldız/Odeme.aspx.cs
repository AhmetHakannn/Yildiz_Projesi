using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace Yıldız
{
    public partial class Odeme : System.Web.UI.Page
    {
        // SQL Bağlantı cümlesi
        string cnnString = ConfigurationManager.ConnectionStrings["YıldızBaglantisi"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SepetiGoster();
                KullaniciBilgileriniGetir();
            }
        }

        // 1. Üye girişi yapılmışsa bilgileri otomatik doldurur
        void KullaniciBilgileriniGetir()
        {
            if (Session["MusteriID"] != null)
            {
                // Kayıt sayfasında Session'a attığımız bilgileri çekiyoruz
                txtAdSoyad.Text = Session["MusteriAd"]?.ToString();
                txtAdres.Text = Session["MusteriAdres"]?.ToString();
            }
        }

        // 2. Sepetteki ürünleri sağ tarafta listeler ve toplamı hesaplar
        void SepetiGoster()
        {
            DataTable dt = Session["Sepetim"] as DataTable;
            if (dt != null && dt.Rows.Count > 0)
            {
                rpSepet.DataSource = dt;
                rpSepet.DataBind();

                decimal toplam = 0;
                foreach (DataRow row in dt.Rows) { toplam += Convert.ToDecimal(row["Fiyat"]); }
                litToplam.Text = "₺" + toplam.ToString("N2");
            }
            else
            {
                // Sepet boşsa ürünlere geri gönder
                Response.Redirect("Urunler.aspx");
            }
        }

        // 3. Ödemeyi tamamla ve veritabanına kaydet
        protected void btnOdemeYap_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtAdSoyad.Text) || string.IsNullOrEmpty(txtAdres.Text))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Lütfen teslimat bilgilerini eksiksiz doldurun!');", true);
                return;
            }

            decimal toplamTutar = 0;
            DataTable dt = Session["Sepetim"] as DataTable;
            if (dt != null)
            {
                foreach (DataRow row in dt.Rows) { toplamTutar += Convert.ToDecimal(row["Fiyat"]); }
            }

            // --- SİPARİŞİ VERİTABANINA KAYDET ---
            using (SqlConnection baglanti = new SqlConnection(cnnString))
            {
                // MusteriID kolonunu da ekledik ki 'Siparişlerim' sayfasında görünebilsin
                string sql = "INSERT INTO Siparisler (MusteriAd, Adres, ToplamTutar, MusteriID) VALUES (@ad, @adres, @tutar, @mid)";
                SqlCommand komut = new SqlCommand(sql, baglanti);

                komut.Parameters.AddWithValue("@ad", txtAdSoyad.Text);
                komut.Parameters.AddWithValue("@adres", txtAdres.Text);
                komut.Parameters.AddWithValue("@tutar", toplamTutar);

                // Üye girişi varsa ID'yi, yoksa NULL değerini gönderir
                komut.Parameters.AddWithValue("@mid", Session["MusteriID"] ?? DBNull.Value);

                baglanti.Open();
                komut.ExecuteNonQuery();
            }

            // İşlem başarılı, sepeti temizle ve yönlendir
            Session["Sepetim"] = null;
            string mesaj = "Sayın " + txtAdSoyad.Text + ", siparişiniz başarıyla alındı!";
            string script = "alert('" + mesaj + "'); window.location.href='Default.aspx';";
            ScriptManager.RegisterStartupScript(this, GetType(), "redirect", script, true);
        }
    }
}