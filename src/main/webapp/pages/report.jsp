<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Bài 4 - Thống kê</title>
    <style>
        /* CSS nhúng để định dạng tổng thể trang */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f6;
            margin: 20px;
            color: #333;
        }

        h2 {
            text-align: center;
            color: #007bff; /* Màu tiêu đề chính */
            margin-bottom: 30px;
            font-size: 2em;
        }

        /* Định dạng cho bảng */
        table {
            width: 80%; /* Chiếm 80% chiều rộng container */
            margin: 0 auto; /* Căn giữa bảng */
            border-collapse: collapse;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Thêm bóng đổ nhẹ */
            background-color: #ffffff; /* Nền trắng cho bảng */
            border-radius: 8px; /* Bo tròn góc bảng */
            overflow: hidden; /* Cần thiết để bo tròn góc bảng có border */
        }

        /* Định dạng cho tiêu đề cột (Header) */
        th {
            background-color: #007bff; /* Màu nền header */
            color: white; /* Màu chữ header */
            padding: 15px;
            text-align: left;
            font-weight: 600;
            border: none; /* Bỏ border mặc định giữa các tiêu đề */
        }

        /* Định dạng cho các ô dữ liệu (Data Cells) */
        td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd; /* Đường kẻ ngang phân cách hàng */
            text-align: left;
            font-size: 0.95em;
        }

        /* Hiệu ứng xen kẽ màu hàng (Zebra Striping) */
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        /* Hiệu ứng khi di chuột qua hàng */
        tr:hover {
            background-color: #e9e9e9;
            transition: background-color 0.3s;
        }

        /* Loại bỏ border dưới cùng của hàng cuối cùng */
        tr:last-child td {
            border-bottom: none;
        }

    </style>
</head>
<body>

<h2>📊 THỐNG KÊ LƯỢT CHIA SẺ (SHARE)</h2>

<table>
    <thead>
    <tr>
        <th>Tiêu đề Video</th>
        <th>Số lượt Share</th>
        <th>Ngày Share đầu</th>
        <th>Ngày Share cuối</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="row" items="${items}">
        <tr>
            <td>${row[0]}</td>
            <td>${row[1]}</td>
            <td>${row[2]}</td>
            <td>${row[3]}</td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>