<%@ Page Title="Siparişlerim" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Siparislerim.aspx.cs" Inherits="Yıldız.Siparislerim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="text-center mb-5">
            <h2 class="display-5 fw-bold text-primary">🍕 Sipariş Geçmişim</h2>
            <p class="text-muted">Geçmişte verdiğiniz tüm lezzetli siparişlerin listesi.</p>
        </div>

        <div class="card shadow border-0 rounded-4 overflow-hidden">
            <asp:GridView ID="gvGecmis" runat="server" CssClass="table table-hover mb-0" 
                AutoGenerateColumns="False" GridLines="None" Width="100%">
                <Columns>
                    <asp:BoundField DataField="Tarih" HeaderText="Sipariş Tarihi" DataFormatString="{0:dd MMMM yyyy HH:mm}" />
                    <asp:BoundField DataField="MusteriAd" HeaderText="Alıcı Adı" />
                    <asp:BoundField DataField="Adres" HeaderText="Teslimat Adresi" />
                    <asp:BoundField DataField="ToplamTutar" HeaderText="Tutar" DataFormatString="₺{0:N2}" 
                        ItemStyle-CssClass="fw-bold text-success" />
                </Columns>
                <HeaderStyle CssClass="table-dark" />
                <EmptyDataTemplate>
                    <div class="p-5 text-center">
                        <h4 class="text-muted">Henüz bir siparişiniz bulunmuyor.</h4>
                        <a href="Urunler.aspx" class="btn btn-primary rounded-pill mt-3">Hemen Alışverişe Başla</a>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>

        <div class="text-center mt-5">
            <a href="Default.aspx" class="btn btn-outline-secondary rounded-pill px-4">🏠 Ana Sayfaya Dön</a>
        </div>
    </div>
</asp:Content>