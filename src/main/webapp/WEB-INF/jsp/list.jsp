<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Book Management System</title>
    <style>
        body { text-align: center; font-family: 'Times New Roman', Times, serif; background-color: #f4f6f9; color: #333; margin: 0; padding: 20px;}
        .center-container { display: flex; flex-direction: column; align-items: center; justify-content: center; width: 100%;}
        h2 { color: #2c3e50; }
        table { margin: 20px auto; border-collapse: collapse; width: 80%; max-width: 800px; background-color: rgb(255, 255, 255);}
        th, td { border: 1px solid #ddd; padding: 12px; text-align: center; }
        th { background-color: #000000; color: white; }
        a { color: #000000; margin: 0 5px; font-weight: bold; }
        .btn { display: inline-block; padding: 10px 20px; background-color: #000000; color: rgb(255, 255, 255); border: none; border-radius: 5px; cursor: pointer; margin-bottom: 20px;}
    </style>
</head>
<body>
    <div class="center-container">
        <h2>Book Library</h2>
        <a href="/add" class="btn">Add</a>
        <table>
            <tr>
                <th>Title</th>
                <th>Author</th>
                <th>Price ($)</th>
                <th>Actions</th>
            </tr>
            <c:forEach var="book" items="${books}">
                <tr>
                    <td>${book.title}</td>
                    <td>${book.author}</td>
                    <td>${book.price}</td>
                    <td>
                        <a href="/edit/${book.id}">Edit</a> |
                        <a href="/delete/${book.id}">Delete</a>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty books}">
                <tr><td colspan="4">No books.</td></tr>
            </c:if>
        </table>
    </div>
</body>
</html>
