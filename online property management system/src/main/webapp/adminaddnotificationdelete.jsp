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
	int id=Integer.parseInt(request.getParameter("id"));
PreparedStatement ps=con.prepareStatement("delete from adminaddnotifications where s_no=?");
ps.setInt(1,id);	    

int n=ps.executeUpdate();
if(n>1){
	%>
	<jsp:forward page="adminviewnotifications.jsp"/>
	<%
}
else{
	%>
	<jsp:forward page="adminviewnotifications.jsp"/>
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