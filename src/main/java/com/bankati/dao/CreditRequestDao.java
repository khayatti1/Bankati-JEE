package com.bankati.dao;

import com.bankati.model.CreditRequest;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CreditRequestDao {
    private Connection connection;

    public CreditRequestDao(Connection connection) {
        this.connection = connection;
    }

    public List<CreditRequest> findByClientId(Long clientId) throws SQLException {
        List<CreditRequest> requests = new ArrayList<>();
        String sql = "SELECT * FROM credit_requests WHERE client_id = ? ORDER BY created_at DESC";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setLong(1, clientId);
            ResultSet rs = statement.executeQuery();
            while (rs.next()) {
                requests.add(mapCreditRequest(rs));
            }
        }
        return requests;
    }

    public List<CreditRequest> findAllPending() throws SQLException {
        List<CreditRequest> requests = new ArrayList<>();
        String sql = "SELECT * FROM credit_requests WHERE status = 'PENDING' ORDER BY created_at DESC";
        try (Statement statement = connection.createStatement();
             ResultSet rs = statement.executeQuery(sql)) {
            while (rs.next()) {
                requests.add(mapCreditRequest(rs));
            }
        }
        return requests;
    }

    public void save(CreditRequest request) throws SQLException {
        String sql = "INSERT INTO credit_requests (client_id, amount, duration_months, purpose) VALUES (?, ?, ?, ?)";
        try (PreparedStatement statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            statement.setLong(1, request.getClientId());
            statement.setDouble(2, request.getAmount());
            statement.setInt(3, request.getDurationMonths());
            statement.setString(4, request.getPurpose());
            statement.executeUpdate();

            try (ResultSet generatedKeys = statement.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    request.setId(generatedKeys.getLong(1));
                }
            }
        }
    }

    public void delete(Long id) throws SQLException {
        String sql = "DELETE FROM credit_requests WHERE id = ? AND status = 'PENDING'";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setLong(1, id);
            statement.executeUpdate();
        }
    }

    public void updateStatus(Long id, String status, Long processedBy) throws SQLException {
        String sql = "UPDATE credit_requests SET status = ?, processed_at = NOW(), processed_by = ? WHERE id = ?";
        try (PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, status);
            statement.setLong(2, processedBy);
            statement.setLong(3, id);
            statement.executeUpdate();
        }
    }

    private CreditRequest mapCreditRequest(ResultSet rs) throws SQLException {
        CreditRequest request = new CreditRequest();
        request.setId(rs.getLong("id"));
        request.setClientId(rs.getLong("client_id"));
        request.setAmount(rs.getDouble("amount"));
        request.setDurationMonths(rs.getInt("duration_months"));
        request.setPurpose(rs.getString("purpose"));
        request.setStatus(rs.getString("status"));
        request.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
        if (rs.getTimestamp("processed_at") != null) {
            request.setProcessedAt(rs.getTimestamp("processed_at").toLocalDateTime());
        }
        request.setProcessedBy(rs.getLong("processed_by"));
        return request;
    }

    public int countPendingRequests() throws SQLException {
        String sql = "SELECT COUNT(*) FROM credit_requests WHERE status = 'PENDING'";
        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }

    public double sumApprovedCredits() throws SQLException {
        String sql = "SELECT SUM(amount) FROM credit_requests WHERE status = 'APPROVED'";
        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            return rs.next() ? rs.getDouble(1) : 0.0;
        }
    }

    public int countByClientId(long clientId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM credit_requests WHERE client_id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, clientId);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    public int countPendingByClientId(long clientId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM credit_requests WHERE client_id = ? AND status = 'PENDING'";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setLong(1, clientId);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

}