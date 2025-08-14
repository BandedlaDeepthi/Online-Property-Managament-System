<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ include file="connect.jsp" %>
<%
try{
	String email=request.getParameter("email");
PreparedStatement ps=con.prepareStatement("delete  from vendor where email=?");
ps.setString(1,email);	    

int n=ps.executeUpdate();
if(n>1){
	%>
	<jsp:forward page="adminviewvendor.jsp"/>
	<%
}
else{
	%>
	<jsp:forward page="adminviewvendor.jsp"/>
	<%
}
}
catch(Exception e)
{
	e.printStackTrace();
}
%>

</body>
</html>