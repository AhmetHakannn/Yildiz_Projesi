<%@ Page Title="Admin Girişi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Yıldız.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-4">
                <div class="card shadow-lg border-0 rounded-4 p-4 text-center">
                    <div class="mb-4">
                        <i class="fas fa-user-shield fa-4x text-warning"></i>
                        <h2 class="fw-bold mt-2">Yönetici Girişi</h2>
                    </div>
                    <div class="mb-3 text-start">
                        <label class="form-label fw-bold">Kullanıcı Adı</label>
                        <asp:TextBox ID="txtUser" runat="server" CssClass="form-control rounded-pill px-3"></asp:TextBox>
                    </div>
                    <div class="mb-4 text-start">
                        <label class="form-label fw-bold">Şifre</label>
                        <asp:TextBox ID="txtPass" runat="server" CssClass="form-control rounded-pill px-3" TextMode="Password"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnLogin" runat="server" Text="Giriş Yap" 
                        CssClass="btn btn-dark w-100 rounded-pill py-2 fw-bold" OnClick="btnLogin_Click" />
                    <asp:Label ID="lblHata" runat="server" CssClass="text-danger mt-3 d-block" Text=""></asp:Label>
                </div>
            </div>
        </div>
    </div>
</asp:Content>