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

}

