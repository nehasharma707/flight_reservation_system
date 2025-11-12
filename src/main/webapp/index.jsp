<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Book Flight | Nimbus Airlines</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>
<body class="booking-bg">

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="booking-card p-4 shadow mt-5">
                <h2 class="text-center mb-4 text-primary fw-bold"><i class="fa-solid fa-plane"></i> Book Your Flight</h2>
                <form action="book" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Passenger Name:</label>
                        <input type="text" class="form-control" name="passengerName" placeholder="Enter your name" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Source:</label>
                        <input type="text" class="form-control" name="source" placeholder="Enter source city" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Destination:</label>
                        <input type="text" class="form-control" name="destination" placeholder="Enter destination city" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Travel Date:</label>
                        <input type="date" class="form-control" name="travelDate" required>
                    </div>

                    <div class="d-grid mt-4">
                        <button type="submit" class="btn btn-success btn-lg">
                            <i class="fa-solid fa-ticket"></i> Book Flight
                        </button>
                    </div>
                </form>

                <div class="text-center mt-3">
                    <a href="home.jsp" class="btn btn-outline-primary">
                        <i class="fa-solid fa-arrow-left"></i> Back to Home
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
