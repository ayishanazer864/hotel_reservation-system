package com.hotel.dao;

import com.hotel.model.Room;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    public List<Room> searchAvailableRooms() throws SQLException {
        List<Room> list = new ArrayList<>();
        String sql = "SELECT id, room_number, type, price, is_available FROM rooms WHERE is_available = true";
        try (Connection c = DBUtil.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Room r = new Room();
                r.setId(rs.getInt("id"));
                r.setRoomNumber(rs.getString("room_number"));
                r.setType(rs.getString("type"));
                r.setPrice(rs.getDouble("price"));
                r.setAvailable(rs.getBoolean("is_available"));
                list.add(r);
            }
        }
        return list;
    }

    public Room findById(int id) throws SQLException {
        String sql = "SELECT id, room_number, type, price, is_available FROM rooms WHERE id = ?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Room r = new Room();
                    r.setId(rs.getInt("id"));
                    r.setRoomNumber(rs.getString("room_number"));
                    r.setType(rs.getString("type"));
                    r.setPrice(rs.getDouble("price"));
                    r.setAvailable(rs.getBoolean("is_available"));
                    return r;
                }
            }
        }
        return null;
    }

    public boolean markRoomBooked(int id) throws SQLException {
        String sql = "UPDATE rooms SET is_available = false WHERE id = ?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        }
    }
}
