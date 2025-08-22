package com.bankati.web;

import com.bankati.dao.*;
import com.bankati.model.*;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet(name = "ControllerServlet",
        urlPatterns = {"/login", "/logout", "/register",
                "/admin/dashboard", "/admin/users", "/admin/credit-requests", "/admin/process-request",
                "/admin/add-user", "/admin/update-user", "/admin/delete-user",
                "/client/dashboard", "/client/profile", "/client/account", "/client/credit-requests",
                "/client/new-request", "/client/delete-request", "/update-profile"})
public class ControllerServlet extends HttpServlet {
    private Connection connection;
    private UserDao userDao;
    private AccountDao accountDao;
    private CreditRequestDao creditRequestDao;

    @Override
    public void init() throws ServletException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/bankati";
            String username = "root";
            String password = "";
            connection = DriverManager.getConnection(url, username, password);
            userDao = new UserDao(connection);
            accountDao = new AccountDao(connection);
            creditRequestDao = new CreditRequestDao(connection);
        } catch (Exception e) {
            throw new ServletException("Database connection failed", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        HttpSession session = request.getSession(false);

        try {
            if (path.equals("/login")) {
                showLogin(request, response);
            } else if (path.equals("/logout")) {
                logout(request, response);
            } else if (path.equals("/register")) {
                showRegister(request, response);
            } else if (path.equals("/admin/delete-user")) {
                handleDeleteUser(request, response);
            } else if (session != null && session.getAttribute("user") != null) {
                User user = (User) session.getAttribute("user");

                if (user.getRole().equals("ADMIN")) {
                    handleAdminGet(request, response, path, user);
                } else {
                    handleClientGet(request, response, path, user);
                }
            } else {
                response.sendRedirect("login");
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getServletPath();
        HttpSession session = request.getSession(false);

        try {
            if (path.equals("/login")) {
                login(request, response);
            } else if (path.equals("/register")) {
                register(request, response);
            } else if (path.equals("/admin/add-user")) {
                handleAddUser(request, response);
            } else if (path.equals("/admin/update-user")) {
                handleUpdateUser(request, response);
            } else if (session != null && session.getAttribute("user") != null) {
                User user = (User) session.getAttribute("user");

                if (user.getRole().equals("ADMIN")) {
                    handleAdminPost(request, response, path, user);
                } else {
                    handleClientPost(request, response, path, user);
                }
            } else {
                response.sendRedirect("login");
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void handleAddUser(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        User newUser = new User();
        newUser.setUsername(request.getParameter("username"));
        newUser.setPassword(request.getParameter("password"));
        newUser.setRole("CLIENT");
        newUser.setFullName(request.getParameter("fullName"));
        newUser.setEmail(request.getParameter("email"));
        newUser.setPhone(request.getParameter("phone"));

        userDao.save(newUser);

        Account account = new Account();
        account.setUserId(newUser.getId());
        account.setAccountNumber("ACC" + System.currentTimeMillis());

        // Générer un solde aléatoire entre 1000 et 10000 MAD
        double minBalance = 1000.0;
        double maxBalance = 10000.0;
        double balance = minBalance + (Math.random() * (maxBalance - minBalance));
        balance = Math.round(balance * 100.0) / 100.0; // Arrondir à 2 décimales
        account.setBalance(balance);
        account.setCurrency("MAD");

        String sql = "INSERT INTO accounts (user_id, account_number, balance, currency) VALUES (?, ?, ?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setLong(1, account.getUserId());
            statement.setString(2, account.getAccountNumber());
            statement.setDouble(3, account.getBalance());
            statement.setString(4, account.getCurrency());
            statement.executeUpdate();
        }

        response.sendRedirect("users");
    }

    private void handleUpdateUser(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        User user = new User();
        user.setId(Long.parseLong(request.getParameter("userId")));
        user.setFullName(request.getParameter("fullName"));
        user.setEmail(request.getParameter("email"));
        user.setPhone(request.getParameter("phone"));

        userDao.update(user);
        response.sendRedirect("users");
    }

    private void handleDeleteUser(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        Long userId = Long.parseLong(request.getParameter("id"));
        userDao.delete(userId);
        response.sendRedirect("users");
    }

    private void showLogin(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(request, response);
    }

    private void showRegister(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(request, response);
    }

    private void login(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = userDao.findByUsername(username);

        if (user != null && user.getPassword().equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            if (user.getRole().equals("ADMIN")) {
                response.sendRedirect("admin/dashboard");
            } else {
                response.sendRedirect("client/dashboard");
            }
        } else {
            request.setAttribute("error", "Invalid username or password");
            showLogin(request, response);
        }
    }

    private void register(HttpServletRequest request, HttpServletResponse response) throws SQLException, ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        if (userDao.findByUsername(username) != null) {
            request.setAttribute("error", "Username already exists");
            showRegister(request, response);
            return;
        }

        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setRole("CLIENT");
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);

        userDao.save(user);

        // Create account for the new user
        Account account = new Account();
        account.setUserId(user.getId());
        account.setAccountNumber("ACC" + System.currentTimeMillis());
        account.setBalance(0.0);
        account.setCurrency("MAD");

        String sql = "INSERT INTO accounts (user_id, account_number, balance, currency) VALUES (?, ?, ?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setLong(1, account.getUserId());
            statement.setString(2, account.getAccountNumber());
            statement.setDouble(3, account.getBalance());
            statement.setString(4, account.getCurrency());
            statement.executeUpdate();
        }

        request.setAttribute("success", "Registration successful. Please login.");
        showLogin(request, response);
    }

    private void logout(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect("login");
    }

    private void handleAdminGet(HttpServletRequest request, HttpServletResponse response, String path, User user)
            throws SQLException, ServletException, IOException {
        if (path.equals("/admin/dashboard")) {
            // Nouvelles statistiques dynamiques
            int clientCount = userDao.countClients();
            int pendingRequests = creditRequestDao.countPendingRequests();
            double totalCredits = creditRequestDao.sumApprovedCredits();

            request.setAttribute("clientCount", clientCount);
            request.setAttribute("pendingRequests", pendingRequests);
            request.setAttribute("totalCredits", totalCredits);

            request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
        } else if (path.equals("/admin/users")) {
            String searchTerm = request.getParameter("search");
            List<User> users;

            if (searchTerm != null && !searchTerm.isEmpty()) {
                users = userDao.searchUsers(searchTerm);
            } else {
                users = userDao.findAll();
            }

            request.setAttribute("users", users);
            request.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(request, response);
        } else if (path.equals("/admin/credit-requests")) {
            List<CreditRequest> requests = creditRequestDao.findAllPending();
            request.setAttribute("requests", requests);
            request.getRequestDispatcher("/WEB-INF/views/admin/credit-requests.jsp").forward(request, response);
        }
    }

    private void handleClientGet(HttpServletRequest request, HttpServletResponse response, String path, User user)
            throws SQLException, ServletException, IOException {
        if (path.equals("/client/dashboard")) {
            // Nouvelles statistiques pour le client
            Account account = accountDao.findByUserId(user.getId());
            int creditRequestsCount = creditRequestDao.countByClientId(user.getId());
            int pendingRequestsCount = creditRequestDao.countPendingByClientId(user.getId());

            request.setAttribute("account", account);
            request.setAttribute("creditRequestsCount", creditRequestsCount);
            request.setAttribute("pendingRequestsCount", pendingRequestsCount);

            request.getRequestDispatcher("/WEB-INF/views/client/dashboard.jsp").forward(request, response);
        } else if (path.equals("/client/profile")) {
            request.getRequestDispatcher("/WEB-INF/views/client/profile.jsp").forward(request, response);
        } else if (path.equals("/client/account")) {
            Account account = accountDao.findByUserId(user.getId());
            request.setAttribute("account", account);
            request.getRequestDispatcher("/WEB-INF/views/client/account.jsp").forward(request, response);
        } else if (path.equals("/client/credit-requests")) {
            List<CreditRequest> requests = creditRequestDao.findByClientId(user.getId());
            request.setAttribute("requests", requests);
            request.getRequestDispatcher("/WEB-INF/views/client/credit-requests.jsp").forward(request, response);
        } else if (path.equals("/client/new-request")) {
            request.getRequestDispatcher("/WEB-INF/views/client/new-request.jsp").forward(request, response);
        }
    }


    private void handleAdminPost(HttpServletRequest request, HttpServletResponse response, String path, User admin)
            throws SQLException, ServletException, IOException {
        if (path.equals("/admin/process-request")) {
            Long requestId = Long.parseLong(request.getParameter("requestId"));
            String action = request.getParameter("action");

            if (action.equals("approve")) {
                creditRequestDao.updateStatus(requestId, "APPROVED", admin.getId());
            } else {
                creditRequestDao.updateStatus(requestId, "REJECTED", admin.getId());
            }

            response.sendRedirect("credit-requests");
        }
    }

    private void handleClientPost(HttpServletRequest request, HttpServletResponse response, String path, User user)
            throws SQLException, ServletException, IOException {
        if (path.equals("/update-profile")) {
            user.setFullName(request.getParameter("fullName"));
            user.setEmail(request.getParameter("email"));
            user.setPhone(request.getParameter("phone"));

            userDao.update(user);
            request.getSession().setAttribute("user", user);
            request.setAttribute("success", "Profile updated successfully");
            request.getRequestDispatcher("/WEB-INF/views/client/profile.jsp").forward(request, response);
        } else if (path.equals("/client/new-request")) {
            CreditRequest creditRequest = new CreditRequest();
            creditRequest.setClientId(user.getId());
            creditRequest.setAmount(Double.parseDouble(request.getParameter("amount")));
            creditRequest.setDurationMonths(Integer.parseInt(request.getParameter("duration")));
            creditRequest.setPurpose(request.getParameter("purpose"));
            creditRequest.setStatus("PENDING");

            creditRequestDao.save(creditRequest);
            response.sendRedirect("credit-requests");
        } else if (path.equals("/client/delete-request")) {
            Long requestId = Long.parseLong(request.getParameter("requestId"));
            creditRequestDao.delete(requestId);
            response.sendRedirect("credit-requests");
        }
    }

    @Override
    public void destroy() {
        try {
            if (connection != null) {
                connection.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}