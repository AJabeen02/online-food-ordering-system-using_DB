<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<style>
table {
    width: 80%;
    margin: auto;
    border-collapse: collapse;
}

th, td {
    padding: 10px;
    border: 1px solid black;
    text-align: center;
}

th {
    background: #333;
    color: white;
}
</style>

<h2 style="text-align:center;">Order History</h2>

<table>
<tr>
    <th>Food ID</th>
    <th>Quantity</th>
    <th>Total</th>
</tr>

<%
Integer user_id = (Integer) session.getAttribute("user_id");

if(user_id != null){

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/foodorder","root","Sumaya07@");

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM orders WHERE user_id=?");

ps.setInt(1, user_id);
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("food_id") %></td>
    <td><%= rs.getInt("quantity") %></td>
    <td>&#8377; <%= rs.getDouble("total") %></td>
</tr>

<%
}

con.close();

} else {
%>

<tr>
    <td colspan="3">Please login first</td>
</tr>

<%
}
%>

</table>
