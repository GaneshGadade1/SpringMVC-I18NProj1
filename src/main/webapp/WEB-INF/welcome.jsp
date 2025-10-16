<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<fmt:setLocale value="${param.lang != null ? param.lang : 'en'}"/>
<fmt:setBundle basename="messages"/>

<html>
<head>
    <title><fmt:message key="customer.details"/></title>
</head>
<body style="text-align:center;">
    
    <!-- Language Selection -->
    <form action="" method="get">
        <label><fmt:message key="select.language"/></label>
        <select name="lang" onchange="this.form.submit()">
            <option value="en" ${param.lang == 'en' ? 'selected' : ''}>English</option>
            <option value="fr" ${param.lang == 'fr' ? 'selected' : ''}>Français</option>
            <option value="hi" ${param.lang == 'hi' ? 'selected' : ''}>हिंदी</option>
            <option value="de" ${param.lang == 'de' ? 'selected' : ''}>Deutsch</option>
            <option value="mr" ${param.lang == 'mr' ? 'selected' : ''}>मराठी</option>
        </select>
    </form>

    <h2><fmt:message key="customer.details"/></h2>

    <form action="repo" method="post">
        <p>
            <label><fmt:message key="id"/>:</label>
            <input type="text" name="id" placeholder="Enter ID" required />
        </p>

        <p>
            <label><fmt:message key="name"/>:</label>
            <input type="text" name="name" placeholder="Enter Name" required />
        </p>

        <p>
            <label><fmt:message key="sal"/>:</label>
            <input type="text" name="sal" placeholder="Enter Salary" required />
        </p>

        <p>
            <input type="submit" value="<fmt:message key='submit'/>" />
        </p>

        <!-- Pass selected language along with form -->
        <input type="hidden" name="lang" value="${param.lang != null ? param.lang : 'en'}"/>
    </form>
</body>
</html>
