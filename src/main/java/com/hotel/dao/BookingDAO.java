package com.hotel.dao;

import java.sql.*;

public class BookingDAO {
    public boolean createBooking(String name, String email, String phone, int roomId, Date checkin, Date checkout) throws SQLException {
        String sql = "INSERT INTO bookings(user_name, user_email, user_phone, room_id, checkin_date, checkout_date) VALUES(?,?,?,?,?,?)";
        try (Connection c = DBUtil.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, phone);
            ps.setInt(4, roomId);
            ps.setDate(5, checkin);
            ps.setDate(6, checkout);
            int rows = ps.executeUpdate();
            return rows == 1;
        }
    }
}
