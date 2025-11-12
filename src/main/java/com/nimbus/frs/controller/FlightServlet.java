package com.nimbus.frs.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.util.*;
import com.nimbus.frs.model.Flight;

public class FlightServlet extends HttpServlet {

    private static final List<Flight> flightList = new ArrayList<>();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String passengerName = request.getParameter("passengerName");
        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        String travelDate = request.getParameter("travelDate");

        if (passengerName == null || source == null || destination == null || travelDate == null ||
                passengerName.isEmpty() || source.isEmpty() || destination.isEmpty() || travelDate.isEmpty()) {

            request.setAttribute("errorMessage", "All fields are required!");
            RequestDispatcher rd = request.getRequestDispatcher("index.jsp");
            rd.forward(request, response);
            return;
        }

        int bookingId = new Random().nextInt(100000);

        Flight flight = new Flight(bookingId, passengerName, source, destination, travelDate);
        synchronized (flightList) {
            flightList.add(flight);
        }

        request.setAttribute("flight", flight);
        RequestDispatcher rd = request.getRequestDispatcher("success.jsp");
        rd.forward(request, response);
    }

    public static List<Flight> getFlightList() {
        return flightList;
    }
}




