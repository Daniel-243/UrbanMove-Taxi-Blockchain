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

}

