<%@ Page Title="Ürünler" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Urunler.aspx.cs" Inherits="Yıldız.Urunler" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="text-center mb-5">
            <h1 class="display-4 fw-bold">⭐ Yıldız Market Vitrini</h1>
        </div>

        <div class="row justify-content-center mb-5">
            <div class="col-md-6 text-center">
                <div class="input-group shadow-sm rounded-pill overflow-hidden">
                    <asp:TextBox ID="txtArama" runat="server" CssClass="form-control border-0 ps-4 py-3" placeholder="Ürün ara..."></asp:TextBox>
                    <asp:Button ID="btnAra" runat="server" Text="🔍 Ara" CssClass="btn btn-warning px-4 fw-bold" OnClick="btnAra_Click" />
                </div>
            </div>
        </div>
        
        <div class="row">
            <asp:Repeater ID="rpUrunler" runat="server">
                <ItemTemplate>
                    <%-- Resim linki boşsa ürünü d-none ile sakla --%>
                    <div class='col-lg-3 col-md-6 mb-4 <%# string.IsNullOrEmpty(Eval("Emoji").ToString()) ? "d-none" : "" %>'>
                        <div class="card h-100 shadow-sm border-0 rounded-4 overflow-hidden">
                            <img src='<%# Eval("Emoji") %>' class="w-100" style="height: 200px; object-fit: cover;" 
                                 onerror="this.parentElement.parentElement.style.display='none';" />
                            <div class="card-body text-center d-flex flex-column justify-content-between">
                                <div>
                                    <h5 class="fw-bold"><%# Eval("UrunAd") %></h5>
                                    <h4 class="text-success fw-bold">₺<%# Eval("Fiyat") %></h4>
                                </div>
                                <asp:LinkButton ID="btnSepeteEkle" runat="server" 
                                    CssClass="btn btn-primary rounded-pill mt-3 py-2 fw-bold"
                                    CommandName='<%# Eval("UrunAd") %>' CommandArgument='<%# Eval("Fiyat") %>'
                                    OnCommand="btnSepeteEkle_Command">🛒 SEPETE EKLE</asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>