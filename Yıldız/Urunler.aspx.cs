using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Yıldız
{
    public partial class Urunler : System.Web.UI.Page
    {
        string cnnString = ConfigurationManager.ConnectionStrings["YıldızBaglantisi"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) Listele();
        }

        void Listele(string ara = "")
        {
            using (SqlConnection baglanti = new SqlConnection(cnnString))
            {
                // Sadece resmi olanları getiriyoruz
                string sql = "SELECT * FROM Urunler WHERE Emoji IS NOT NULL AND Emoji <> ''";
                if (!string.IsNullOrEmpty(ara)) sql += " AND UrunAd LIKE @p";

                SqlCommand komut = new SqlCommand(sql, baglanti);
                if (!string.IsNullOrEmpty(ara)) komut.Parameters.AddWithValue("@p", "%" + ara + "%");

                SqlDataAdapter da = new SqlDataAdapter(komut);
                DataTable dt = new DataTable();
                da.Fill(dt);
                rpUrunler.DataSource = dt;
                rpUrunler.DataBind();
            }
        }

        protected void btnAra_Click(object sender, EventArgs e) { Listele(txtArama.Text.Trim()); }

        protected void btnSepeteEkle_Command(object sender, CommandEventArgs e)
        {
            DataTable dt = Session["Sepetim"] as DataTable ?? new DataTable();
            if (dt.Columns.Count == 0) { dt.Columns.Add("UrunAd"); dt.Columns.Add("Fiyat", typeof(decimal)); }
            dt.Rows.Add(e.CommandName, Convert.ToDecimal(e.CommandArgument));
            Session["Sepetim"] = dt;
            Response.Redirect("Odeme.aspx");
        }
    }
}