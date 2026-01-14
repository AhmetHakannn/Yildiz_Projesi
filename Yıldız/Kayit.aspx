<%@ Page Title="Kayıt Ol" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Kayit.aspx.cs" Inherits="Yıldız.Kayit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="card shadow border-0 rounded-4 p-4">
                    <h2 class="fw-bold mb-4 text-center text-primary">✨ Kayıt Ol</h2>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Ad Soyad</label>
                        <asp:TextBox ID="txtAd" runat="server" CssClass="form-control rounded-pill"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">E-Posta</label>
                        <asp:TextBox ID="txtMail" runat="server" CssClass="form-control rounded-pill" TextMode="Email"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Şifre</label>
                        <asp:TextBox ID="txtSifre" runat="server" CssClass="form-control rounded-pill" TextMode="Password"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Adres</label>
                        <asp:TextBox ID="txtAdres" runat="server" CssClass="form-control rounded-3" TextMode="MultiLine" Rows="3"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnKayit" runat="server" Text="Hesabımı Oluştur" 
                        CssClass="btn btn-primary w-100 rounded-pill py-2 fw-bold" OnClick="btnKayit_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>