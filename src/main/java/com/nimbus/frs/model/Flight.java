package com.nimbus.frs.model;

public class Flight {
    private int bookingId;
    private String passengerName;
    private String source;
    private String destination;
    private String travelDate;

    // Constructor
    public Flight(int bookingId, String passengerName, String source, String destination, String travelDate) {
        this.bookingId = bookingId;
        this.passengerName = passengerName;
        this.source = source;
        this.destination = destination;
        this.travelDate = travelDate;
    }

    // Getters
    public int getBookingId() { return bookingId; }
    public String getPassengerName() { return passengerName; }
    public String getSource() { return source; }
    public String getDestination() { return destination; }
    public String getTravelDate() { return travelDate; }
}
