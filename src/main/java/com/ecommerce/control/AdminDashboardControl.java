package com.ecommerce.control;

import com.ecommerce.dao.OrderDao;
import com.ecommerce.entity.Account;
import com.ecommerce.entity.Order;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "AdminDashboardControl", value = "/admin-dashboard")
public class AdminDashboardControl extends HttpServlet {

    OrderDao orderDao = new OrderDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Account account = (Account) session.getAttribute("account");

        // Not logged in → redirect to login
        if (account == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        // Not an admin → redirect to home
        if (account.getIsAdmin() != 1) {
            response.sendRedirect(request.getContextPath() + "/");
            return;
        }

        // Fetch all orders from DB
        List<Order> allOrders = orderDao.getAllOrders();

        // Compute summary stats
        double totalRevenue = allOrders.stream().mapToDouble(Order::getTotal).sum();
        long totalCustomers = allOrders.stream()
                .map(o -> o.getAccount() != null ? o.getAccount().getId() : 0)
                .distinct().count();

        request.setAttribute("all_orders", allOrders);
        request.setAttribute("total_revenue", totalRevenue);
        request.setAttribute("total_customers", totalCustomers);

        RequestDispatcher rd = request.getRequestDispatcher("admin-dashboard.jsp");
        rd.forward(request, response);
    }
}
