<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Welcome | Nimbus Airlines</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold fs-4 text-primary" href="#">
      <i class="fa-solid fa-plane"></i> Nimbus Airlines
    </a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link active fw-semibold" href="home.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link fw-semibold" href="index.jsp">Book Flight</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- Hero Section -->
<div class="hero text-center text-dark d-flex flex-column justify-content-center align-items-center">
  <div data-aos="fade-down" class="bg-white bg-opacity-75 p-4 rounded shadow-sm" style="max-width: 600px;">
      <h1 class="fw-bold display-5 text-primary">Your Journey Begins Here</h1>
      <p class="fs-5 mt-3 text-secondary">Book flights quickly, safely, and affordably with Nimbus Airlines.</p>
      <a href="index.jsp" data-aos="zoom-in" class="btn btn-primary btn-lg mt-3 fw-bold shadow">
        <i class="fa-solid fa-ticket"></i> Book Now
      </a>
  </div>
</div>

<!-- Footer -->
<footer class="footer mt-auto text-center py-3 bg-dark text-light">
  <p>© 2025 Nimbus Airlines | Designed by Neha Sharma 💙</p>
</footer>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script>AOS.init();</script>

</body>
</html>



