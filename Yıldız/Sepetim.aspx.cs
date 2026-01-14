using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Yıldız
{
    public partial class Sepetim : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SepetiGoster();
            }
        }

        void SepetiGoster()
        {
            DataTable dt = Session["Sepetim"] as DataTable;
            if (dt != null && dt.Rows.Count > 0)
            {
                gvSepet.DataSource = dt;
                gvSepet.DataBind();

                decimal toplam = 0;
                foreach (DataRow row in dt.Rows)
                {
                    toplam += Convert.ToDecimal(row["Fiyat"]);
                }
                litToplam.Text = "₺" + toplam.ToString("N2");
                btnOdemeGec.Visible = true;
            }
            else
            {
                gvSepet.DataSource = null;
                gvSepet.DataBind();
                litToplam.Text = "₺0,00";
                btnOdemeGec.Visible = false;
            }
        }

        protected void gvSepet_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Sil")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                DataTable dt = Session["Sepetim"] as DataTable;

                if (dt != null && dt.Rows.Count > index)
                {
                    dt.Rows[index].Delete();
                    dt.AcceptChanges();
                    Session["Sepetim"] = dt;
                    SepetiGoster();
                }
            }
        }

        protected void btnOdemeGec_Click(object sender, EventArgs e)
        {
            Response.Redirect("Odeme.aspx");
        }
    }
}