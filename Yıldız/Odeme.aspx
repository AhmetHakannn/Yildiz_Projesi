<%@ Page Title="Ödeme Sayfası" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Odeme.aspx.cs" Inherits="Yıldız.Odeme" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="row">
            <div class="col-md-7">
                <div class="card shadow-sm border-0 rounded-4 p-4">
                    <h3 class="fw-bold mb-4 text-primary">💳 Ödeme Bilgileri</h3>
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Adınız Soyadınız</label>
                        <asp:TextBox ID="txtAdSoyad" runat="server" CssClass="form-control rounded-pill"></asp:TextBox>
                    </div>
                    
                    <div class="mb-3">
                        <label class="form-label fw-bold">Teslimat Adresi</label>
                        <asp:TextBox ID="txtAdres" runat="server" CssClass="form-control rounded-4" TextMode="MultiLine" Rows="3"></asp:TextBox>
                    </div>
                    
                    <div class="row">
                        <div class="col-md-8 mb-3">
                            <label class="form-label fw-bold">Kart Numarası</label>
                            <asp:TextBox ID="txtKartNo" runat="server" CssClass="form-control rounded-pill" placeholder="0000 0000 0000 0000"></asp:TextBox>
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label fw-bold">CVC</label>
                            <asp:TextBox ID="txtCVC" runat="server" CssClass="form-control rounded-pill" placeholder="123"></asp:TextBox>
                        </div>
                    </div>
                    
                    <asp:Button ID="btnOdemeYap" runat="server" Text="Ödemeyi Güvenle Tamamla" 
                        CssClass="btn btn-success btn-lg w-100 rounded-pill fw-bold mt-4" OnClick="btnOdemeYap_Click" />
                </div>
            </div>

            <div class="col-md-5">
                <div class="card shadow-sm border-0 rounded-4 p-4 bg-light">
                    <h4 class="fw-bold mb-3">Sipariş Özeti</h4>
                    <hr />
                    <asp:Repeater ID="rpSepet" runat="server">
                        <ItemTemplate>
                            <div class="d-flex justify-content-between mb-2">
                                <span><%# Eval("UrunAd") %></span>
                                <span class="fw-bold">₺<%# Eval("Fiyat") %></span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    <hr />
                    <div class="d-flex justify-content-between">
                        <h4 class="fw-bold">Toplam Tutar:</h4>
                        <h4 class="text-success fw-bold">
                            <asp:Literal ID="litToplam" runat="server"></asp:Literal>
                        </h4>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>