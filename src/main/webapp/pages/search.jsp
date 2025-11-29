<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Bài 3 - Tìm kiếm</title>
    <style>
        /* CSS nhúng để định dạng tổng thể trang */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #e9ecef; /* Màu nền xám nhạt */
            margin: 0;
            padding: 30px;
            color: #333;
        }

        /* Tiêu đề chính */
        h2 {
            text-align: center;
            color: #17a2b8; /* Màu xanh ngọc cho tiêu đề */
            margin-bottom: 25px;
            font-size: 2.2em;
            font-weight: 600;
        }

        /* Container cho phần Tìm kiếm */
        .search-container {
            background-color: #ffffff;
            padding: 30px;
            margin: 0 auto 30px auto;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            width: 600px;
            max-width: 95%;
            text-align: center;
        }

        /* Form tìm kiếm */
        .search-form {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px; /* Khoảng cách giữa các thành phần */
        }

        /* Input từ khóa */
        input[name="keyword"] {
            flex-grow: 1; /* Cho phép input chiếm phần lớn không gian */
            padding: 12px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            font-size: 1em;
            max-width: 400px;
        }

        /* Nút Tìm */
        button {
            padding: 12px 20px;
            background-color: #28a745; /* Màu xanh lá cây cho nút hành động */
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 1em;
            cursor: pointer;
            transition: background-color 0.3s;
            font-weight: bold;
        }

        button:hover {
            background-color: #1e7e34;
        }

        hr {
            border: 0;
            border-top: 1px solid #ccc;
            margin: 30px auto;
            width: 80%;
        }

        /* Định dạng bảng kết quả */
        table {
            width: 80%;
            margin: 0 auto;
            border-collapse: collapse;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            background-color: #ffffff;
            border-radius: 8px;
            overflow: hidden;
        }

        th {
            background-color: #17a2b8; /* Màu xanh ngọc cho header bảng */
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            border: none;
        }

        td {
            padding: 12px 15px;
            border-bottom: 1px solid #eee;
            text-align: left;
            font-size: 0.95em;
        }

        /* Hiệu ứng xen kẽ màu hàng */
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        /* Hiệu ứng khi di chuột qua hàng */
        tr:hover {
            background-color: #e2f4f7;
            transition: background-color 0.3s;
        }

        /* Căn giữa cột Views */
        td:nth-child(3) {
            text-align: center;
        }
        th:nth-child(3) {
            text-align: center;
        }
    </style>
</head>
<body>

<h2>🔍 TÌM KIẾM VIDEO</h2>

<div class="search-container">
    <form action="search" method="post" class="search-form">
        <label for="keyword-input" style="font-weight: 600;">Từ khóa:</label>
        <input id="keyword-input" name="keyword" placeholder="Nhập tên video..." required>
        <button type="submit">Tìm</button>
    </form>
</div>

<hr>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Views</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="v" items="${items}">
        <tr>
            <td>${v.id}</td>
            <td>${v.title}</td>
            <td>${v.views}</td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>