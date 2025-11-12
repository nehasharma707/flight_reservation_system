package com.nimbus.frs.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.util.*;
import com.nimbus.frs.model.Flight;

public class ViewBookingsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        List<Flight> flightList = FlightServlet.getFlightList();

        out.println("<html><head><title>All Bookings</title>");
        out.println("<style>");
        out.println("body{font-family: Poppins, sans-serif; background:#f2f6fc; text-align:center;}");
        out.println("table{margin:auto; border-collapse:collapse; width:80%; background:white; box-shadow:0 4px 15px rgba(0,0,0,0.1);}");
        out.println("th,td{border:1px solid #ccc; padding:10px;}");
        out.println("th{background:#007bff; color:white;}");
        out.println("</style></head><body>");
        out.println("<h2>📋 All Flight Bookings</h2>");

        if (flightList.isEmpty()) {
            out.println("<p>No bookings found!</p>");
        } else {
            out.println("<table>");
            out.println("<tr><th>Booking ID</th><th>Passenger Name</th><th>Source</th><th>Destination</th><th>Travel Date</th></tr>");
            for (Flight f : flightList) {
                out.println("<tr>");
                out.println("<td>" + f.getBookingId() + "</td>");
                out.println("<td>" + f.getPassengerName() + "</td>");
                out.println("<td>" + f.getSource() + "</td>");
                out.println("<td>" + f.getDestination() + "</td>");
                out.println("<td>" + f.getTravelDate() + "</td>");
                out.println("</tr>");
            }
            out.println("</table>");
        }

        out.println("<br><a href='home.jsp'>🏠 Back to Home</a>");
        out.println("</body></html>");
    }
}

