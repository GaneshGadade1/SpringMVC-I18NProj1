<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!-- Set locale based on request parameter or default to English -->
<fmt:setLocale value="${param.lang != null ? param.lang : 'en'}" />
<fmt:setBundle basename="messages" />

<html>
<head>
    <title><fmt:message key="customer.details" /></title>
</head>
<body style="text-align:center;">

    <h2><fmt:message key="customer.details" /></h2>

    <p><fmt:message key="id" />: ${cust.id}</p>
    <p><fmt:message key="name" />: ${cust.name}</p>
    <p><fmt:message key="salary" />: ${cust.sal}</p>
    
    <a href="/"><fmt:message key="back" /></a>
    
    <br><br>
    <!-- Language Switch Links -->
    <a href="${pageContext.request.contextPath}/repo?lang=en">English</a> 
    <a href="${pageContext.request.contextPath}/repo?lang=fr">Français</a> 
    <a href="${pageContext.request.contextPath}/repo?lang=hi">हिंदी</a> 
    <a href="${pageContext.request.contextPath}/repo?lang=de">Deutsch</a> 
    <a href="${pageContext.request.contextPath}/repo?lang=mr">मराठी</a>

</body>
</html>
