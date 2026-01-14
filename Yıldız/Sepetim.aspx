<%@ Page Title="Sepetim" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Sepetim.aspx.cs" Inherits="Yıldız.Sepetim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <h2 class="fw-bold mb-4 text-primary"><i class="fas fa-shopping-cart"></i> Sepetim</h2>
        <div class="row">
            <div class="col-md-8">
                <div class="card shadow border-0 rounded-4 overflow-hidden mb-4">
                    <%-- GridView içinde OnRowCommand ve ID isimleri C# tarafıyla aynı olmalı --%>
                    <asp:GridView ID="gvSepet" runat="server" CssClass="table table-hover mb-0" 
                        AutoGenerateColumns="False" GridLines="None" OnRowCommand="gvSepet_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="UrunAd" HeaderText="Ürün Adı" />
                            <asp:BoundField DataField="Fiyat" HeaderText="Fiyat" DataFormatString="₺{0:N2}" ItemStyle-CssClass="fw-bold text-success" />
                            
                            <asp:TemplateField HeaderText="İşlem">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnSil" runat="server" 
                                        CommandName="Sil" 
                                        CommandArgument='<%# Container.DataItemIndex %>' 
                                        CssClass="btn btn-sm btn-outline-danger rounded-pill">
                                        <i class="fas fa-trash"></i> Sil
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <HeaderStyle CssClass="table-light" />
                        <EmptyDataTemplate>
                            <div class="p-5 text-center text-muted">Sepetiniz şu an boş.</div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card shadow border-0 rounded-4 p-4 text-center">
                    <h4 class="fw-bold mb-3">Toplam Tutar</h4>
                    <h2 class="text-success fw-bold mb-4"><asp:Literal ID="litToplam" runat="server"></asp:Literal></h2>
                    <asp:Button ID="btnOdemeGec" runat="server" Text="Ödeme Adımına Geç" 
                        CssClass="btn btn-primary btn-lg w-100 rounded-pill fw-bold" OnClick="btnOdemeGec_Click" />
                    <a href="Urunler.aspx" class="btn btn-link text-decoration-none mt-2">Alışverişe Devam Et</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>