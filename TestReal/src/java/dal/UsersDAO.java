package dal;

import java.util.ArrayList;
import java.util.List;
import model.Users;

public class UsersDAO extends MyDAO {

    public List<Users> getAllUsers() {
        int user_id;
        String username, password, email, full_name;
        boolean isAdmin, isSeller;
        double balance;
        String created_at;
        String avt;
        boolean isRecharge;
        boolean has_used_first_discount;
        Users x;
        List<Users> t = new ArrayList<>();
        xSql = "select * from Users";
        try {
            ps = con.prepareStatement(xSql);
            rs = ps.executeQuery();
            while (rs.next()) {
                user_id = rs.getInt("user_id");
                username = rs.getString("username");
                password = rs.getString("password");
                email = rs.getString("email");
                full_name = rs.getString("full_name");
                isAdmin = rs.getBoolean("isAdmin");
                isSeller = rs.getBoolean("isSeller");
                balance = rs.getDouble("balance");
                created_at = rs.getString("created_at");
                avt = rs.getString("avt");
                isRecharge = rs.getBoolean("isRecharge");
                has_used_first_discount = rs.getBoolean("has_used_first_discount");

                x = new Users(user_id, username, password, email, full_name,
               isAdmin, isSeller, balance, created_at, avt,
               isRecharge, has_used_first_discount);

                t.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return t;
    }

    public Users getLoginUsers(String logUsername, String logPassword) {
        int user_id;
        String username, password, email, full_name;
        boolean isAdmin, isSeller;
        double balance;
        String created_at;
        String avt;
        boolean isRecharge;
        boolean has_used_first_discount;
        Users x = null;
        xSql = "select * from Users where username=? and password=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setString(1, logUsername);
            ps.setString(2, logPassword);
            rs = ps.executeQuery();
            if (rs.next()) {
                user_id = rs.getInt("user_id");
                username = rs.getString("username");
                password = rs.getString("password");
                email = rs.getString("email");
                full_name = rs.getString("full_name");
                isAdmin = rs.getBoolean("isAdmin");
                isSeller = rs.getBoolean("isSeller");
                balance = rs.getDouble("balance");
                created_at = rs.getString("created_at");
                avt = rs.getString("avt");
                isRecharge = rs.getBoolean("isRecharge");
                has_used_first_discount = rs.getBoolean("has_used_first_discount");

                x = new Users(user_id, username, password, email, full_name,
              isAdmin, isSeller, balance, created_at, avt,
              isRecharge, has_used_first_discount);

            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return x;
    }

    public Users getUserByUsername(String signUsername) {
        int user_id;
        String username, password, email, full_name;
        boolean isAdmin, isSeller;
        double balance;
        String created_at;
        String avt;
        boolean isRecharge;
        boolean has_used_first_discount;
        
        Users x = null;

        xSql = "select * from Users where username = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setString(1, signUsername);
            rs = ps.executeQuery();
            if (rs.next()) {
                user_id = rs.getInt("user_id");
                username = rs.getString("username");
                password = rs.getString("password");
                email = rs.getString("email");
                full_name = rs.getString("full_name");
                isAdmin = rs.getBoolean("isAdmin");
                isSeller = rs.getBoolean("isSeller");
                balance = rs.getDouble("balance");
                created_at = rs.getString("created_at");
                avt = rs.getString("avt");
                isRecharge = rs.getBoolean("isRecharge");
                has_used_first_discount = rs.getBoolean("has_used_first_discount");

                x = new Users(user_id, username, password, email, full_name,
              isAdmin, isSeller, balance, created_at, avt,
              isRecharge, has_used_first_discount);

            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return x;
    }

    public void signUpUsers(String signUsername, String signPassword, String signFull_name, String signEmail) {
        xSql = "insert into Users(username, password, full_name, email) values(?, ?, ?, ?)";
        try {
            ps = con.prepareStatement(xSql);
            ps.setString(1, signUsername);
            ps.setString(2, signPassword);
            ps.setString(3, signFull_name);
            ps.setString(4, signEmail);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void recharging(int rid, double recharge) {
        xSql = "update Users set balance = balance + ? where user_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setDouble(1, recharge);
            ps.setInt(2, rid);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public Users getUserById(int user_id) {
        String username, password, email, full_name;
        boolean isAdmin, isSeller;
        double balance;
        String created_at;
        String avt;
        boolean isRecharge;
        boolean has_used_first_discount;
        Users x = null;

        xSql = "select * from Users where user_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, user_id);
            rs = ps.executeQuery();
            if (rs.next()) {
                username = rs.getString("username");
                password = rs.getString("password");
                email = rs.getString("email");
                full_name = rs.getString("full_name");
                isAdmin = rs.getBoolean("isAdmin");
                isSeller = rs.getBoolean("isSeller");
                balance = rs.getDouble("balance");
                created_at = rs.getString("created_at");
                avt = rs.getString("avt");
                isRecharge = rs.getBoolean("isRecharge");
                has_used_first_discount = rs.getBoolean("has_used_first_discount");

                x = new Users(user_id, username, password, email, full_name,
              isAdmin, isSeller, balance, created_at, avt,
              isRecharge, has_used_first_discount);

            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return (x);
    }

    public void deleteUsers(int user_id) {
        xSql = "delete from Users where user_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, user_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateUserInfo(Users user) {
        xSql = "update Users set username=?, full_name=?, email=?, password=?, avt=? where user_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getFull_name());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPassword());
            ps.setString(5, user.getAvt());
            ps.setInt(6, user.getUser_id());
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateUserBalance(int user_id, double newBalance) {
        xSql = "update Users set balance = ? where user_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setDouble(1, newBalance);
            ps.setInt(2, user_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void setUsedFirstDiscount(int user_id) {
        xSql = "update Users set isRecharge = 1 where user_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, user_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void markUsedFirstDiscount(int user_id) {
        xSql = "update Users set has_used_first_discount = 1 where user_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, user_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
