<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>ĐĂNG NHẬP (BÀI 2)</title>
    <style>
        /* CSS nhúng để định dạng tổng thể trang */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f6; /* Màu nền nhẹ nhàng */
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh; /* Chiếm toàn bộ chiều cao màn hình */
            margin: 0;
        }

        .login-container {
            background-color: #ffffff; /* Màu nền cho form */
            padding: 40px;
            border-radius: 10px; /* Bo tròn góc */
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1); /* Thêm bóng đổ nhẹ */
            width: 350px;
            max-width: 90%;
            text-align: center;
        }

        h2 {
            color: #333; /* Màu chữ tiêu đề */
            margin-bottom: 25px;
            font-size: 1.8em;
        }

        .error-message {
            color: #e74c3c; /* Màu đỏ nổi bật cho thông báo lỗi */
            margin-bottom: 20px;
            font-weight: bold;
            font-size: 1em;
            display: block; /* Đảm bảo nó chiếm một dòng riêng */
        }

        form > div {
            text-align: left;
            margin-bottom: 20px;
        }

        label {
            display: block; /* Đảm bảo label chiếm một dòng */
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
            font-size: 0.9em;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box; /* Tính cả padding và border vào width */
            font-size: 1em;
            transition: border-color 0.3s;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: #007bff; /* Màu viền khi focus */
            outline: none; /* Bỏ viền mặc định của trình duyệt */
        }

        button {
            width: 100%;
            padding: 12px;
            background-color: #007bff; /* Màu nút chính */
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 1em;
            cursor: pointer;
            transition: background-color 0.3s ease;
            font-weight: bold;
        }

        button:hover {
            background-color: #0056b3; /* Màu nút khi hover */
        }
    </style>
</head>
<body>

<div class="login-container">
    <h2>ĐĂNG NHẬP (BÀI 2)</h2>
    <%-- Sử dụng class để định dạng thông báo lỗi --%>
    <h3 class="error-message">${message}</h3>
    <form action="login" method="post">

        <div>
            <label for="username-input">Tên đăng nhập / Email:</label>
            <input type="text" id="username-input" name="username" required>
        </div>

        <div>
            <label for="password-input">Mật khẩu:</label>
            <input type="password" id="password-input" name="password" required>
        </div>

        <button type="submit">Đăng nhập</button>
    </form>
</div>

</body>
</html>