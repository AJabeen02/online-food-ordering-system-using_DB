<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>

<style>
body {
    font-family: Arial;
    margin: 0;
    background: url('https://images.unsplash.com/photo-1504674900247-0877df9cc836');
    background-size: cover;
    background-attachment: fixed;
}

/* Dark overlay */
.overlay {
    background: rgba(0,0,0,0.7);
    min-height: 100vh;
    padding: 20px;
}

/* Title */
h2 {
    text-align: center;
    color: white;
}

/* Card style */
.card {
    width: 250px;
    background: white;
    padding: 15px;
    margin: 20px;
    display: inline-block;
    border-radius: 15px;
    box-shadow: 0 5px 15px black;
    transition: 0.3s;
    text-align: center;
}

.card:hover {
    transform: scale(1.1);
}

/* Food image */
.card img {
    width: 100%;
    height: 150px;
    border-radius: 10px;
}

/* Button */
button {
    background: orange;
    color: white;
    padding: 10px;
    border-radius: 20px;
    border: none;
    cursor: pointer;
}

button:hover {
    background: red;
}
</style>

<div class="overlay">

<h2>🍽️ Food Menu</h2>

<%
Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/foodorder","root","Sumaya07@");

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM food");

while(rs.next()){
    
    String name = rs.getString("name");
    double price = rs.getDouble("price");

    // Set image based on food name
    String img = "";

    if(name.equalsIgnoreCase("Pizza")){
        img = "https://cdn.pixabay.com/photo/2024/04/18/10/41/ai-generated-8704060_1280.jpg";
    } else if(name.equalsIgnoreCase("Burger")){
        img = "https://cdn.pixabay.com/photo/2023/09/25/22/08/ai-generated-8276129_1280.jpg";
    } else if(name.equalsIgnoreCase("Pasta")){
        img = "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEjlaPmCJJdU2hIl2hXWn3MKR22M2oOsVYpw-4gzq3qKfTcOM5gUeaR00_We0O1nFCpY2kA-XghqpdCkTjirg9oo-0aLDP7p4iC7FrOkMGjcn9e7wlfnIU7zmFQS2h8fOp0V7vWd4KEIDpyDKI_SbvSdMzCE2qFIxiFvOBmIRung08HRbeM4mVM_Qmqc/s2088/154A3F81-EDD7-4DEB-A97D-64D3F10F25E2_1_201_a.jpg";
    } 
      else if(name.equalsIgnoreCase("sandwich")){
        img = "https://somethingaboutsandwiches.com/wp-content/uploads/2022/09/salami-sandwiches.jpg";
    } 
      else if(name.equalsIgnoreCase("Fried Rice")){
        img = "https://www.kannammacooks.com/wp-content/uploads/street-style-chicken-rice-recipe-1-3.jpg";
    } 
       else if(name.equalsIgnoreCase("Ice Cream")){
        img = "https://www.willflyforfood.net/wp-content/uploads/2022/05/ice-cream-flavors-chocolate.jpg"
                + "";
    } 
%>
%>

<div class="card">
    <img src="<%= img %>">
    <h3><%= name %></h3>
    <p>Price: &#8377; <%= price %></p>

    <form action="orderservlet" method="post">
        <input type="hidden" name="food_id" value="<%= rs.getInt("id") %>">
        Qty: <input type="number" name="quantity" required><br><br>
        <button type="submit">Order</button>
    </form>
</div>

<%
}
%>

</div>
