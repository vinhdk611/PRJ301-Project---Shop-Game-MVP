package dal;

import java.util.*;
import model.Feedbacks;
import model.Users;

public class FeedbacksDAO extends MyDAO {

    // === Thêm feedback ===
    public void addFeedback(int userId, int rating, String comment) {
        xSql = "INSERT INTO Feedbacks(user_id, rating, comment) VALUES (?, ?, ?)";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, userId);
            ps.setInt(2, rating);
            ps.setString(3, comment);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Feedbacks> getAllApprovedFeedbacks() {
        List<Feedbacks> list = new ArrayList<>();
        String sql = "select f.*, u.*\n"
                + "from Feedbacks f\n"
                + "join Users u on f.user_id = u.user_id\n"
                + "where f.is_approved = 1"
                + "order by f.created_at DESC";
        try {
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Users user = extractUser(rs);
                Feedbacks fb = extractFeedback(rs);
                fb.setUser(user);
                list.add(fb);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // === Xóa feedback ===
    public void deleteFeedback(int feedbackId) {
        String sql = "DELETE FROM Feedbacks WHERE feedback_id = ?";
        try {
            ps = con.prepareStatement(sql);
            ps.setInt(1, feedbackId);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void setFeedbackStatus(boolean approved, int feedbackId) {
        String sql = "UPDATE Feedbacks SET is_approved = ? WHERE feedback_id = ?";
        try {
            ps = con.prepareStatement(sql);
            ps.setBoolean(1, approved);
            ps.setInt(2, feedbackId);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public void removeNotApprovedFromHome() {
        String sql = "update Feedbacks\n" +
                     "set is_home = 0\n" +
                     "where is_approved = 0";
        try {
            ps = con.prepareStatement(sql);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    

    // === Xóa theo user_id ===
    public void deleteFeedbacksByUserId(int userId) {
        String sql = "DELETE FROM Feedbacks WHERE user_id = ?";
        try {
            ps = con.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private Users extractUser(java.sql.ResultSet rs) throws Exception {
        return new Users(
                rs.getInt("user_id"),
                rs.getString("username"),
                rs.getString("password"),
                rs.getString("email"),
                rs.getString("full_name"),
                rs.getBoolean("isAdmin"),
                rs.getBoolean("isSeller"),
                rs.getDouble("balance"),
                rs.getString("created_at"),
                rs.getString("avt"),
                rs.getBoolean("isRecharge"),
                rs.getBoolean("has_used_first_discount")
        );
    }

    private Feedbacks extractFeedback(java.sql.ResultSet rs) throws Exception {
        int user_id = rs.getInt("user_id");
        UsersDAO udao = new UsersDAO();
        Users user = udao.getUserById(user_id);
        return new Feedbacks(
                rs.getInt("feedback_id"),
                user_id,
                rs.getInt("rating"),
                rs.getString("comment"),
                rs.getString("created_at"),
                rs.getBoolean("is_approved"),
                rs.getBoolean("is_home"),
                user
        );
    }

    public List<Feedbacks> getAllFeedbacks() {
        List<Feedbacks> list = new ArrayList<>();
        xSql = "select f.*, u.*\n"
                + "from Feedbacks f\n"
                + "join Users u on f.user_id = u.user_id\n"
                + "order by f.created_at DESC";
        try {
            ps = con.prepareStatement(xSql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Users user = extractUser(rs);   // sử dụng helper mình đã viết ở phiên bản DAO mới
                Feedbacks fb = extractFeedback(rs);
                fb.setUser(user);
                list.add(fb);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public List<Feedbacks> getAllHomeFeedbacks() {
        List<Feedbacks> list = new ArrayList<>();
        xSql = "select f.*, u.*\n"
                + "from Feedbacks f\n"
                + "join Users u on f.user_id = u.user_id\n"
                + "where f.is_home = 1"
                + "order by f.created_at DESC";
        try {
            ps = con.prepareStatement(xSql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Users user = extractUser(rs);   // sử dụng helper mình đã viết ở phiên bản DAO mới
                Feedbacks fb = extractFeedback(rs);
                fb.setUser(user);
                list.add(fb);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Feedbacks getFeedback(int feedback_id) {
        xSql = "select f.*, u.*\n"
                + "from Feedbacks f\n"
                + "join Users u on f.user_id = u.user_id\n"
                + "where f.feedback_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, feedback_id);
            rs = ps.executeQuery();
            if (rs.next()) {
                Users user = extractUser(rs);
                Feedbacks fb = extractFeedback(rs);
                fb.setUser(user);
                return fb;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public void setFeedbackStatus(String newStatus, int feedbackId) {
        String sql = "update Feedbacks set is_approved = ? where feedback_id = ?";
        try {
            ps = connection.prepareStatement(sql);
            if (newStatus.equals("true")) {
                ps.setInt(1, 1);
            } else {
                ps.setInt(1, 0);
            }
            ps.setInt(2, feedbackId);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void editHomeStatus(int feedbackId, int status) {
        String sql = "update Feedbacks set is_home = ? where feedback_id = ?";
        try {
            ps = con.prepareStatement(sql);
            ps.setInt(1, status);
            ps.setInt(2, feedbackId);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
