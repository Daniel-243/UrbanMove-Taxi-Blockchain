// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract UrbanMove {

// possible states of the booking
enum BookingStatus {
    Requested,
    Accepted,
    Completed,
    Paid,
    Cancelled
}

struct Booking {
    uint256 bookingId;
    address passenger;
    address payable driver;
    uint256 fare;
    BookingStatus status;

}

uint256 public bookingCount;

mapping(uint256 => Booking) public bookings;

// Create a new taxi booking
function createBooking() public payable {

    require(msg.value > 0, "Fare must be greater than zero");

    bookingCount++;

    bookings[bookingCount] = Booking({
        bookingId: bookingCount,
        passenger: msg.sender,
        driver: payable(address(0)),
        fare: msg.value,
        status: BookingStatus.Requested
    });
}

// Allow a driver to accept a taxi booking
function acceptBooking(uint256 _bookingId) public {

    Booking storage booking = bookings[_bookingId];

    require(_bookingId > 0 && _bookingId <= bookingCount,
        "Booking does not exist");

    require(booking.status == BookingStatus.Requested,
        "Booking is not available");

    require(msg.sender != booking.passenger,
        "Passenger cannot be the driver");

    booking.driver = payable(msg.sender);
    booking.status = BookingStatus.Accepted;
}

// Allow the passenger to confirm journey completion
function completeJourney(uint256 _bookingId) public {

    Booking storage booking = bookings[_bookingId];

    require(_bookingId > 0 && _bookingId <= bookingCount,
        "Booking does not exist");

    require(msg.sender == booking.passenger,
        "Only the passenger can confirm completion");

    require(booking.status == BookingStatus.Accepted,
        "Booking must be accepted first");

    booking.status = BookingStatus.Completed;
}

// Release the fare to the driver
function releasePayment(uint256 _bookingId) public {

    Booking storage booking = bookings[_bookingId];

    require(_bookingId > 0 && _bookingId <= bookingCount,
        "Booking does not exist");

    require(msg.sender == booking.passenger,
        "Only the passenger can release payment");

    require(booking.status == BookingStatus.Completed,
        "Journey must be completed first");

    booking.status = BookingStatus.Paid;

    (bool success, ) = booking.driver.call{value: booking.fare}("");

    require(success, "Payment failed");
}

// Cancel a booking and refund the passenger
function cancelBooking(uint256 _bookingId) public {

    Booking storage booking = bookings[_bookingId];

    require(_bookingId > 0 && _bookingId <= bookingCount,
        "Booking does not exist");

    require(msg.sender == booking.passenger,
        "Only the passenger can cancel");

    require(booking.status == BookingStatus.Requested,
        "Only requested bookings can be cancelled");

    booking.status = BookingStatus.Cancelled;

    (bool success, ) = payable(booking.passenger).call{
        value: booking.fare
    }("");

    require(success, "Refund failed");
}


}

