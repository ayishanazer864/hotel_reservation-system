package com.hotel.servlet;

import com.hotel.dao.BookingDAO;
import com.hotel.dao.RoomDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;

@WebServlet("/book")
public class BookingServlet extends HttpServlet {
    private BookingDAO bookingDAO = new BookingDAO();
    private RoomDAO roomDAO = new RoomDAO();

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        int roomId = Integer.parseInt(req.getParameter("roomId"));
        Date checkin = Date.valueOf(req.getParameter("checkin"));
        Date checkout = Date.valueOf(req.getParameter("checkout"));

        try {
            boolean created = bookingDAO.createBooking(name, email, phone, roomId, checkin, checkout);
            if (created) {
                roomDAO.markRoomBooked(roomId);
                req.setAttribute("success", "Booking confirmed for " + name);
                req.getRequestDispatcher("confirm.jsp").forward(req, resp);
            } else {
                req.setAttribute("error", "Could not create booking");
                req.getRequestDispatcher("search.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
