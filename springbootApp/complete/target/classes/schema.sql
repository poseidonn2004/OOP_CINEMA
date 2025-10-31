-- ===========================
-- 🎬 DATABASE SCHEMA - CINEMA PROJECT
-- ===========================

-- Bảng khách hàng
CREATE TABLE IF NOT EXISTS Customer (
    id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    phoneNumber VARCHAR(50)
);

-- Bảng phim
CREATE TABLE IF NOT EXISTS Movie (
    id VARCHAR(50) PRIMARY KEY,
    title VARCHAR(255),
    genre VARCHAR(100),
    duration INT,
    age INT,
    description TEXT
);

-- Bảng phòng chiếu
CREATE TABLE IF NOT EXISTS Room (
    id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    capacity INT
);

-- Bảng ghế
CREATE TABLE IF NOT EXISTS Seat (
    id VARCHAR(50) PRIMARY KEY,
    roomId VARCHAR(50),
    seatNumber VARCHAR(10),
    isAvailable BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (roomId) REFERENCES Room(id)
);

-- Bảng suất chiếu
CREATE TABLE IF NOT EXISTS Showtime (
    id VARCHAR(50) PRIMARY KEY,
    movieId VARCHAR(50),
    roomId VARCHAR(50),
    showDate DATETIME,
    price DECIMAL(10,2),
    FOREIGN KEY (movieId) REFERENCES Movie(id),
    FOREIGN KEY (roomId) REFERENCES Room(id)
);

-- Bảng vé
CREATE TABLE IF NOT EXISTS Ticket (
    id VARCHAR(50) PRIMARY KEY,
    customerId VARCHAR(50),
    showtimeId VARCHAR(50),
    seatId VARCHAR(50),
    bookingDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customerId) REFERENCES Customer(id),
    FOREIGN KEY (showtimeId) REFERENCES Showtime(id),
    FOREIGN KEY (seatId) REFERENCES Seat(id)
);
