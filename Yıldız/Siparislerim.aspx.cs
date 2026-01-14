using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace Yıldız
{
    public partial class Siparislerim : System.Web.UI.Page
    {
        // Web.config içindeki bağlantı cümlesini kullanıyoruz
        string cnnString = ConfigurationManager.ConnectionStrings["YıldızBaglantisi"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Eğer müşteri giriş yapmamışsa, kayıt sayfasına yönlendir
            if (Session["MusteriID"] == null)
            {
                Response.Redirect("Kayit.aspx");
                return;
            }

            if (!IsPostBack)
            {
                ListeGetir();
            }
        }

        void ListeGetir()
        {
            using (SqlConnection baglanti = new SqlConnection(cnnString))
            {
                // Sadece giriş yapmış olan müşterinin ID'sine göre filtreleme yapıyoruz
                string sql = "SELECT Tarih, MusteriAd, Adres, ToplamTutar FROM Siparisler WHERE MusteriID = @mid ORDER BY Tarih DESC";

                SqlCommand komut = new SqlCommand(sql, baglanti);
                komut.Parameters.AddWithValue("@mid", Session["MusteriID"]);

                SqlDataAdapter da = new SqlDataAdapter(komut);
                DataTable dt = new DataTable();

                try
                {
                    baglanti.Open();
                    da.Fill(dt);
                    gvGecmis.DataSource = dt;
                    gvGecmis.DataBind();
                }
                catch (Exception ex)
                {
                    // Hata durumunda ekrana mesaj basabilirsin
                    Response.Write("<script>alert('Hata: " + ex.Message + "');</script>");
                }
            }
        }
    }
}