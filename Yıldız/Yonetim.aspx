<%@ Page Title="Admin Paneli" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Yonetim.aspx.cs" Inherits="Yıldız.Yonetim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <h1 class="fw-bold mb-5 text-center text-primary">🚀 Yıldız Market Yönetim Paneli</h1>

        <div class="card shadow border-0 rounded-4 p-4 mb-5 bg-light">
            <h3 class="fw-bold mb-4 text-dark">✨ Yeni Ürün Ekle</h3>
            <div class="row g-3">
                <div class="col-md-3">
                    <label class="form-label fw-bold">Ürün Adı</label>
                    <asp:TextBox ID="txtUrunAd" runat="server" CssClass="form-control rounded-pill" placeholder="Örn: Tantuni"></asp:TextBox>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-bold">Kategori</label>
                    <asp:DropDownList ID="ddlKategori" runat="server" CssClass="form-select rounded-pill">
                        <asp:ListItem>Yemek</asp:ListItem>
                        <asp:ListItem>Tatlı</asp:ListItem>
                        <asp:ListItem>İçecek</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-bold">Fiyat (₺)</label>
                    <asp:TextBox ID="txtFiyat" runat="server" CssClass="form-control rounded-pill" placeholder="150.00"></asp:TextBox>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-bold">Resim URL</label>
                    <asp:TextBox ID="txtResim" runat="server" CssClass="form-control rounded-pill" placeholder="https://..."></asp:TextBox>
                </div>
                <div class="col-md-2 d-flex align-items-end">
                    <asp:Button ID="btnEkle" runat="server" Text="✅ Ürünü Ekle" CssClass="btn btn-primary w-100 rounded-pill fw-bold" OnClick="btnEkle_Click" />
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-6 mb-4">
                <div class="card shadow border-0 rounded-4 p-4 h-100">
                    <h4 class="fw-bold text-danger mb-3">📦 Gelen Siparişler</h4>
                    <asp:GridView ID="gvSiparisler" runat="server" CssClass="table table-hover" AutoGenerateColumns="False" GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="MusteriAd" HeaderText="Müşteri" />
                            <asp:BoundField DataField="ToplamTutar" HeaderText="Tutar" DataFormatString="₺{0:N2}" />
                            <asp:BoundField DataField="Tarih" HeaderText="Tarih" DataFormatString="{0:d}" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

            <div class="col-lg-6 mb-4">
                <div class="card shadow border-0 rounded-4 p-4 h-100">
                    <h4 class="fw-bold text-success mb-3">🍱 Mevcut Ürünler</h4>
                    <asp:GridView ID="gvUrunler" runat="server" CssClass="table table-hover" AutoGenerateColumns="False" DataKeyNames="UrunID" OnRowDeleting="gvUrunler_RowDeleting" GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="UrunAd" HeaderText="Ürün" />
                            <asp:BoundField DataField="Fiyat" HeaderText="Fiyat" DataFormatString="₺{0:N2}" />
                            <asp:CommandField ShowDeleteButton="True" DeleteText="Sil" ControlStyle-CssClass="btn btn-sm btn-outline-danger rounded-pill px-3" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>
</asp:Content>