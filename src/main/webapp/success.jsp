<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.nimbus.frs.model.Flight" %>
<%
    Flight flight = (Flight) request.getAttribute("flight");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Booking Success | Nimbus Airlines</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(120deg, #e3f2fd, #ffffff);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .ticket-container {
            background: #fff;
            border-radius: 20px;
            max-width: 600px;
            width: 100%;
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            animation: fadeIn 1s ease-in-out;
        }
        .ticket-header {
            border-bottom: 3px solid #007bff;
        }
        .ticket-header h2 {
            font-weight: 700;
        }
        .ticket-header p {
            color: #555;
            font-size: 1.1rem;
        }
        .ticket-body {
            text-align: left;
            line-height: 1.8;
        }
        .btn {
            transition: 0.3s ease;
        }
        .btn:hover {
            transform: scale(1.05);
        }
        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }
    </style>
</head>
<body>

<div class="ticket-container shadow-lg p-4 text-center" id="ticketSection">
    <div class="ticket-header pb-3 mb-3">
        <h2 class="text-primary"><i class="fa-solid fa-plane"></i> Nimbus Airlines</h2>
        <p>Booking Confirmed 🎉</p>
    </div>

    <div class="ticket-body px-3">
        <h5><strong>Booking ID:</strong> <%= flight.getBookingId() %></h5>
        <p><strong>Passenger:</strong> <%= flight.getPassengerName() %></p>
        <p><strong>Source:</strong> <%= flight.getSource() %></p>
        <p><strong>Destination:</strong> <%= flight.getDestination() %></p>
        <p><strong>Travel Date:</strong> <%= flight.getTravelDate() %></p>
    </div>

    <hr>
    <div class="mt-4">
        <!-- ✅ Button for client-side PDF download -->
        <button id="downloadBtn" class="btn btn-outline-primary me-2">
            <i class="fa-solid fa-download"></i> Download Ticket
        </button>
        <a href="viewBookings" class="btn btn-outline-success me-2"><i class="fa-solid fa-list"></i> View All Bookings</a>
        <a href="home.jsp" class="btn btn-outline-danger"><i class="fa-solid fa-house"></i> Home</a>
    </div>

    <div class="mt-4">
        <p class="text-muted small mb-0">© 2025 Nimbus Airlines | Designed by Neha Sharma 💙</p>
    </div>
</div>

<!-- JavaScript for HTML → PDF -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.10.1/html2pdf.bundle.min.js"></script>
<script>
document.getElementById("downloadBtn").addEventListener("click", function () {
    const element = document.getElementById("ticketSection");
    const opt = {
        margin:       0.5,
        filename:     'Nimbus_Ticket.pdf',
        image:        { type: 'jpeg', quality: 0.98 },
        html2canvas:  { scale: 2 },
        jsPDF:        { unit: 'in', format: 'a5', orientation: 'portrait' }
    };
    html2pdf().set(opt).from(element).save();
});
</script>

</body>
</html>

