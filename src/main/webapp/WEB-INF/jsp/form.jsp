<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Book Form</title>
    <style>
        body { text-align: center; font-family: 'Times New Roman', Times, serif; background-color: #ffffff; color: #000000; margin: 0; padding: 20px;}
        .center-container { display: flex; flex-direction: column; align-items: center; justify-content: center; width: 90%; margin-top: 50px; }
        form { border: 1px solid #ddd; padding: 30px; border-radius: 8px; background-color: rgb(255, 255, 255); width: 100%; max-width: 400px; display: flex; flex-direction: column; align-items: center;}
        .form-group { margin-bottom: 20px; width: 100%; text-align: center; }
        label { display: block; margin-bottom: 8px; font-weight: bold; color: #000000; }
        input[type="text"], input[type="number"] { padding: 10px; width: 90%; max-width: 300px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; text-align: center;}
        .btn { padding: 10px 25px; background-color: #000000; color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; margin-top: 10px;}
        a.back-link { display: inline-block; margin-top: 20px; color: #000000; }
    </style>
</head>
<body>
    <div class="center-container">
        <h2>${empty book.id ? 'Add' : 'Edit'}</h2>
        <form action="/save" method="post">
            <c:if test="${not empty book.id}">
                <input type="hidden" name="id" value="${book.id}">
            </c:if>
            <div class="form-group">
                <label>Title:</label>
                <input type="text" name="title" value="${book.title}" required>
            </div>
            <div class="form-group">
                <label>Author:</label>
                <input type="text" name="author" value="${book.author}" required>
            </div>
            <div class="form-group">
                <label>Price:</label>
                <input type="number" name="price" value="${book.price}" required>
            </div>
            <button type="submit" class="btn">Save</button>
        </form>
        <a href="/" class="back-link">Back</a>
    </div>
</body>
</html>
