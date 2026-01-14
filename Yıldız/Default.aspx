<%@ Page Title="Anasayfa" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Yıldız.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="text-center mb-5">
            <h1 class="display-3 fw-bold text-dark mb-3">🏠 Yıldız Market'e Hoş Geldiniz</h1>
            <p class="lead text-muted fs-4">En taze yemekler, tatlılar ve içecekler bir tık uzağınızda.</p>
            <div class="mt-4">
                <a href="Urunler.aspx" class="btn btn-warning btn-lg rounded-pill px-5 fw-bold shadow">Hemen Alışverişe Başla</a>
            </div>
        </div>

        <div class="row g-4 mt-2">
            <div class="col-md-4">
                <div class="card h-100 shadow border-0 rounded-4 p-4 text-center category-card" onclick="location.href='Urunler.aspx?kat=Yemek'" style="cursor:pointer;">
                    <div class="display-1 mb-3">🍔</div>
                    <h3 class="fw-bold text-dark">Lezzetli Yemekler</h3>
                    <p class="text-muted">Doyurucu ana yemekler ve dürümler</p>
                    <span class="btn btn-outline-warning rounded-pill mt-auto">İncele</span>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card h-100 shadow border-0 rounded-4 p-4 text-center category-card" onclick="location.href='Urunler.aspx?kat=Tatlı'" style="cursor:pointer;">
                    <div class="display-1 mb-3">🍰</div>
                    <h3 class="fw-bold text-dark">Tatlı Molası</h3>
                    <p class="text-muted">Gününüzü tatlandıracak efsane tatlılar</p>
                    <span class="btn btn-outline-warning rounded-pill mt-auto">İncele</span>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card h-100 shadow border-0 rounded-4 p-4 text-center category-card" onclick="location.href='Urunler.aspx?kat=İçecek'" style="cursor:pointer;">
                    <div class="display-1 mb-3">🥤</div>
                    <h3 class="fw-bold text-dark">İçecekler</h3>
                    <p class="text-muted">Buz gibi soğuk meşrubatlar</p>
                    <span class="btn btn-outline-warning rounded-pill mt-auto">İncele</span>
                </div>
            </div>
        </div>
    </div>

    <style>
        .category-card { transition: all 0.3s ease; background: white; }
        .category-card:hover { transform: translateY(-15px); box-shadow: 0 1rem 3rem rgba(0,0,0,.15)!important; }
    </style>
</asp:Content>