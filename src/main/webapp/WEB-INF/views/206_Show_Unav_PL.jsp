<%@page import="ds.r3sys.model.ProcessedItem" %>
<%@page import="java.util.*" %>
<%@page import="java.sql.*" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Unavailable Items</title>
<style>
        body 
        {
            font-family: Arial, sans-serif;
            background-image: url('https://st.depositphotos.com/9999814/52407/i/1600/depositphotos_524071248-stock-photo-smart-warehouse-management-system-with.jpg'); /* Background image URL */
            background-size: cover; /* Cover the entire page */
            background-position: center; /* Center the background image */
            margin: 0;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        
        .container 
        {
            width: 100%;
            max-width: 600px;
            background-color: rgba(255, 255, 255, 0.9); /* Semi-transparent white background */
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        table
         {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px; /* Adds space between the table and container */
        }
        
        th, td 
        {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        
        th
         {
            background-color: #3e4444;
            color: white;
            text-transform: uppercase;
        }
        
        tr:hover
        {
            background-color: #c4b7a6;
        }
        
        a
         {
            color: #333;
            text-decoration: none;
            display: block;
            padding: 12px;
        }
        
        a:hover 
        {
            background-color: #b9936c; /* Highlight color on hover */
            color: brown;
        }
</style>
<body>
<% List<ProcessedItem>processedItems = (List<ProcessedItem>)request.getAttribute("unavProList");%>
 <table border="1" style="margin-left: auto; margin-right: auto;">
  <tbody>
    <thead align="center">
       <tr align="center">
        <th colspan="9" style="text-align: center;">View Raw Material Items</th>
      </tr>
    </thead>
   <tr>
       
        	<th>Id</th>
            <th>Name</th>
            <th>Quantity</th>
            <th>Unit</th>
           	<th>Cost Per Unit</th>
   </tr>
                <% for(ProcessedItem r : processedItems) 
                { 
                	if(r.getPquantity()==0)        
  					{ %>
	                    <tr>
	                        <td><%=r.getPid()%></td>
	                        <td><%=r.getPname()%></td>
	                        <td><%=r.getPquantity()%></td>
	                        <td><%=r.getPunit()%></td>
	                        <td><%=r.getPcost()%></td>
	                       
	                    </tr>
                <% 
                } 
                }%>
             
        </tbody>
    </table>

</body>
</html>