<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

<!-- Bootstrap CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(to right, #667eea, #764ba2);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: Arial, sans-serif;
    }

    .success-card {
        background: white;
        padding: 40px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        animation: fadeIn 1s ease-in-out;
    }

    .success-icon {
        font-size: 60px;
        color: green;
        margin-bottom: 15px;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

</head>
<body>

<div class="success-card">
    <div class="success-icon">✔</div>
    <h2>Order Placed Successfully!</h2>
    <p class="text-muted">Thank you for your purchase 🎉</p>

    <a href="index.jsp" class="btn btn-primary mt-3">Go to Home</a>
</div>

<!-- JS -->
<script>
    // Auto redirect after 5 seconds
    setTimeout(function() {
        window.location.href = "index.jsp";
    }, 5000);
</script>

</body>
</html>