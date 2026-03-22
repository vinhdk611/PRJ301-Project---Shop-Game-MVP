package dal;

import java.util.ArrayList;
import java.util.List;
import model.GameAccounts;

public class GameAccountsDAO extends MyDAO {

    public List<GameAccounts> getAllGameAccounts() {
        List<GameAccounts> t = new ArrayList<>();
        xSql = "SELECT * FROM GameAccounts";
        try {
            ps = con.prepareStatement(xSql);
            rs = ps.executeQuery();
            while (rs.next()) {
                GameAccounts x = new GameAccounts(
                        rs.getInt("account_id"),
                        rs.getInt("sell_id"),
                        rs.getString("game_name"),
                        rs.getString("username_in_game"),
                        rs.getString("password_in_game"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getString("img_url"),
                        rs.getString("created_at"),
                        rs.getBoolean("isSell"),
                        rs.getString("acc_name"),
                        rs.getDouble("original_price")
                );
                t.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return t;
    }

    public List<GameAccounts> getNotSoldAndNotInCartAccounts() {
        List<GameAccounts> t = new ArrayList<>();
        xSql = """
            SELECT ga.* FROM GameAccounts ga
            WHERE ga.isSell = 0
            AND NOT EXISTS (
                SELECT 1 FROM CartItems ci WHERE ci.account_id = ga.account_id
            )
        """;
        try {
            ps = con.prepareStatement(xSql);
            rs = ps.executeQuery();
            while (rs.next()) {
                GameAccounts x = new GameAccounts(
                        rs.getInt("account_id"),
                        rs.getInt("sell_id"),
                        rs.getString("game_name"),
                        rs.getString("username_in_game"),
                        rs.getString("password_in_game"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getString("img_url"),
                        rs.getString("created_at"),
                        rs.getBoolean("isSell"),
                        rs.getString("acc_name"),
                        rs.getDouble("original_price")
                );
                t.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return t;
    }

    public List<GameAccounts> getSearchGameAccounts(String search) {
        List<GameAccounts> t = new ArrayList<>();
        xSql = """
            SELECT * FROM GameAccounts ga
            WHERE ga.isSell = 0
            AND NOT EXISTS (SELECT 1 FROM CartItems ci WHERE ci.account_id = ga.account_id)
            AND ga.description LIKE ?
        """;
        try {
            ps = con.prepareStatement(xSql);
            ps.setString(1, "%" + search + "%");
            rs = ps.executeQuery();
            while (rs.next()) {
                GameAccounts x = new GameAccounts(
                        rs.getInt("account_id"),
                        rs.getInt("sell_id"),
                        rs.getString("game_name"),
                        rs.getString("username_in_game"),
                        rs.getString("password_in_game"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getString("img_url"),
                        rs.getString("created_at"),
                        rs.getBoolean("isSell"),
                        rs.getString("acc_name"),
                        rs.getDouble("original_price")
                );
                t.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return t;
    }

    public GameAccounts getGameAccountsById(int account_id) {
        GameAccounts x = null;
        xSql = "SELECT * FROM GameAccounts WHERE account_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, account_id);
            rs = ps.executeQuery();
            if (rs.next()) {
                x = new GameAccounts(
                        rs.getInt("account_id"),
                        rs.getInt("sell_id"),
                        rs.getString("game_name"),
                        rs.getString("username_in_game"),
                        rs.getString("password_in_game"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getString("img_url"),
                        rs.getString("created_at"),
                        rs.getBoolean("isSell"),
                        rs.getString("acc_name"),
                        rs.getDouble("original_price")
                );
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return x;
    }

    public void addGameAccount(int sell_id, String acc_name, String game_name,
            String username_in_game, String password_in_game,
            String description, double price, String img_url) {
        xSql = """
            INSERT INTO GameAccounts
            (sell_id, acc_name, game_name, username_in_game, password_in_game, description, price, original_price, img_url)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
        """;
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, sell_id);
            ps.setString(2, acc_name);
            ps.setString(3, game_name);
            ps.setString(4, username_in_game);
            ps.setString(5, password_in_game);
            ps.setString(6, description);
            ps.setDouble(7, price);
            ps.setDouble(8, price);
            ps.setString(9, img_url);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ Sửa tài khoản (bao gồm acc_name và original_price)
    public void editAccount(int account_id, String acc_name, String game_name, String username,
            String password, String description, double price, String img_url) {
        xSql = """
            UPDATE GameAccounts
            SET acc_name = ?, game_name = ?, username_in_game = ?, password_in_game = ?,
                description = ?, price = ?, img_url = ?
            WHERE account_id = ?
        """;
        try {
            ps = con.prepareStatement(xSql);
            ps.setString(1, acc_name);
            ps.setString(2, game_name);
            ps.setString(3, username);
            ps.setString(4, password);
            ps.setString(5, description);
            ps.setDouble(6, price);
            ps.setString(7, img_url);
            ps.setInt(8, account_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void deleteGameAccounts(int id) {
        xSql = "DELETE FROM GameAccounts WHERE account_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<GameAccounts> getTop5Cheapest() {
        List<GameAccounts> t = new ArrayList<>();
        xSql = """
            SELECT TOP 5 * FROM GameAccounts ga
            WHERE ga.isSell = 0
            AND NOT EXISTS (SELECT 1 FROM CartItems ci WHERE ci.account_id = ga.account_id)
            ORDER BY ga.price ASC
        """;
        try {
            ps = con.prepareStatement(xSql);
            rs = ps.executeQuery();
            while (rs.next()) {
                GameAccounts x = new GameAccounts(
                        rs.getInt("account_id"),
                        rs.getInt("sell_id"),
                        rs.getString("game_name"),
                        rs.getString("username_in_game"),
                        rs.getString("password_in_game"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getString("img_url"),
                        rs.getString("created_at"),
                        rs.getBoolean("isSell"),
                        rs.getString("acc_name"),
                        rs.getDouble("original_price")
                );
                t.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return t;
    }

    public List<GameAccounts> getTop10Earliest() {
        List<GameAccounts> t = new ArrayList<>();
        xSql = """
            SELECT TOP 10 * FROM GameAccounts ga
            WHERE ga.isSell = 0
            AND NOT EXISTS (SELECT 1 FROM CartItems ci WHERE ci.account_id = ga.account_id)
            ORDER BY ga.created_at DESC
        """;
        try {
            ps = con.prepareStatement(xSql);
            rs = ps.executeQuery();
            while (rs.next()) {
                GameAccounts x = new GameAccounts(
                        rs.getInt("account_id"),
                        rs.getInt("sell_id"),
                        rs.getString("game_name"),
                        rs.getString("username_in_game"),
                        rs.getString("password_in_game"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getString("img_url"),
                        rs.getString("created_at"),
                        rs.getBoolean("isSell"),
                        rs.getString("acc_name"),
                        rs.getDouble("original_price")
                );
                t.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return t;
    }

    public void markAsSold(int account_id) {
        xSql = "UPDATE GameAccounts SET isSell = 1 WHERE account_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, account_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public GameAccounts getGameAccountsByUserName(String username_in_game) {
        GameAccounts x = null;
        xSql = "select * from GameAccounts where username_in_game=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setString(1, username_in_game);
            rs = ps.executeQuery();
            if (rs.next()) {
                x = new GameAccounts(
                        rs.getInt("account_id"),
                        rs.getInt("sell_id"),
                        rs.getString("game_name"),
                        rs.getString("username_in_game"),
                        rs.getString("password_in_game"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getString("img_url"),
                        rs.getString("created_at"),
                        rs.getBoolean("isSell"),
                        rs.getString("acc_name"),
                        rs.getDouble("original_price")
                );
                }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return (x);
    }

    public void updatePrice(int account_id, double price) {
        xSql = "update GameAccounts set price = ? where account_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setDouble(1, price);
            ps.setInt(2, account_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public List<GameAccounts> getCateGameAccounts(String searchCat) {
        List<GameAccounts> t = new ArrayList<>();
        xSql = """
            SELECT * FROM GameAccounts ga
            WHERE ga.isSell = 0
            AND NOT EXISTS (SELECT 1 FROM CartItems ci WHERE ci.account_id = ga.account_id)
            AND ga.game_name LIKE ?
        """;
        try {
            ps = con.prepareStatement(xSql);
            ps.setString(1, "%" + searchCat + "%");
            rs = ps.executeQuery();
            while (rs.next()) {
                GameAccounts x = new GameAccounts(
                        rs.getInt("account_id"),
                        rs.getInt("sell_id"),
                        rs.getString("game_name"),
                        rs.getString("username_in_game"),
                        rs.getString("password_in_game"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getString("img_url"),
                        rs.getString("created_at"),
                        rs.getBoolean("isSell"),
                        rs.getString("acc_name"),
                        rs.getDouble("original_price")
                );
                t.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return t;
    }
}
