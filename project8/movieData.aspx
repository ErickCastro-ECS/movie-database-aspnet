<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="movieData.aspx.cs" Inherits="project8.Defualt" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Project 8 - Movies Database</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Image ID="imageBanner" runat="server" AlternateText="Movie Banner" ImageUrl="~/Images/banner.jpg" Width="100%" Height="250px"/>
        </div>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM [Movie] WHERE [MovieID] = @MovieID" InsertCommand="INSERT INTO [Movie] ([MovieTitle], [YearMade], [Stars], [Rating], [MovieType]) VALUES (@MovieTitle, @YearMade, @Stars, @Rating, @MovieType)" SelectCommand="SELECT [MovieID], [MovieTitle], [YearMade], [Stars], [Rating], [MovieType] FROM [Movie]" UpdateCommand="UPDATE [Movie] SET [MovieTitle] = @MovieTitle, [YearMade] = @YearMade, [Stars] = @Stars, [Rating] = @Rating, [MovieType] = @MovieType WHERE [MovieID] = @MovieID">
            <DeleteParameters>
                <asp:Parameter Name="MovieID" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="MovieTitle" Type="String" />
                <asp:Parameter Name="YearMade" Type="Int32" />
                <asp:Parameter Name="Stars" Type="Double" />
                <asp:Parameter Name="Rating" Type="String" />
                <asp:Parameter Name="MovieType" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="MovieTitle" Type="String" />
                <asp:Parameter Name="YearMade" Type="Int32" />
                <asp:Parameter Name="Stars" Type="Double" />
                <asp:Parameter Name="Rating" Type="String" />
                <asp:Parameter Name="MovieType" Type="String" />
                <asp:Parameter Name="MovieID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="MovieID" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None" PageSize="5">
            <AlternatingRowStyle BackColor="White" />
            <Columns>
                <asp:CommandField ShowEditButton="True" />
                <asp:BoundField DataField="MovieID" HeaderText="MovieID" InsertVisible="False" ReadOnly="True" SortExpression="MovieID" />
                <asp:BoundField DataField="MovieTitle" HeaderText="MovieTitle" SortExpression="MovieTitle" />
                <asp:BoundField DataField="YearMade" HeaderText="YearMade" SortExpression="YearMade" />
                <asp:BoundField DataField="Stars" HeaderText="Stars" SortExpression="Stars" />
                <asp:BoundField DataField="Rating" HeaderText="Rating" SortExpression="Rating" />
                <asp:BoundField DataField="MovieType" HeaderText="MovieType" SortExpression="MovieType" />
            </Columns>
            <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
            <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
            <SortedAscendingCellStyle BackColor="#FDF5AC" />
            <SortedAscendingHeaderStyle BackColor="#4D0000" />
            <SortedDescendingCellStyle BackColor="#FCF6C0" />
            <SortedDescendingHeaderStyle BackColor="#820000" />
        </asp:GridView>
    </form>
</body>
</html>
