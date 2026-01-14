using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Yıldız
{
    public partial class Yonetim : System.Web.UI.Page
    {
        string cnnString = ConfigurationManager.ConnectionStrings["YıldızBaglantisi"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // EĞER GİRİŞ YAPILMAMIŞSA LOGIN SAYFASINA KOV!
            if (Session["AdminGiris"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack) VerileriTazele();
        }

        void VerileriTazele()
        {
            using (SqlConnection baglanti = new SqlConnection(cnnString))
            {
                // Siparişleri getir
                SqlDataAdapter daSiparis = new SqlDataAdapter("SELECT TOP 10 * FROM Siparisler ORDER BY Tarih DESC", baglanti);
                DataTable dtSiparis = new DataTable();
                daSiparis.Fill(dtSiparis);
                gvSiparisler.DataSource = dtSiparis;
                gvSiparisler.DataBind();

                // Ürünleri getir
                SqlDataAdapter daUrun = new SqlDataAdapter("SELECT * FROM Urunler ORDER BY UrunID DESC", baglanti);
                DataTable dtUrun = new DataTable();
                daUrun.Fill(dtUrun);
                gvUrunler.DataSource = dtUrun;
                gvUrunler.DataBind();
            }
        }

        // --- YENİ ÜRÜN EKLEME ---
        protected void btnEkle_Click(object sender, EventArgs e)
        {
            using (SqlConnection baglanti = new SqlConnection(cnnString))
            {
                string sql = "INSERT INTO Urunler (UrunAd, Kategori, Fiyat, Emoji, Stok) VALUES (@ad, @kat, @fiyat, @resim, 100)";
                SqlCommand komut = new SqlCommand(sql, baglanti);
                komut.Parameters.AddWithValue("@ad", txtUrunAd.Text);
                komut.Parameters.AddWithValue("@kat", ddlKategori.SelectedValue);
                komut.Parameters.AddWithValue("@fiyat", Convert.ToDecimal(txtFiyat.Text));
                komut.Parameters.AddWithValue("@resim", txtResim.Text);

                baglanti.Open();
                komut.ExecuteNonQuery();
            }
            VerileriTazele(); // Listeyi güncelle
            txtUrunAd.Text = txtFiyat.Text = txtResim.Text = ""; // Kutuları temizle
        }

        // --- ÜRÜN SİLME ---
        protected void gvUrunler_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int urunID = Convert.ToInt32(gvUrunler.DataKeys[e.RowIndex].Value);
            using (SqlConnection baglanti = new SqlConnection(cnnString))
            {
                SqlCommand komut = new SqlCommand("DELETE FROM Urunler WHERE UrunID = @id", baglanti);
                komut.Parameters.AddWithValue("@id", urunID);
                baglanti.Open();
                komut.ExecuteNonQuery();
            }
            VerileriTazele();
        }
    }
}