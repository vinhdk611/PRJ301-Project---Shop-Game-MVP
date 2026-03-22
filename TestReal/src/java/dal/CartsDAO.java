/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import java.util.ArrayList;
import java.util.List;
import model.CartItems;
import model.Carts;

/**
 *
 * @author OS
 */
public class CartsDAO extends MyDAO {

    //cart
    public void addCartWhenSignUp(int user_id, String created_at) {
        xSql = "insert into Carts(user_id, created_at) values(?, ?)";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, user_id);
            ps.setString(2, created_at);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public Carts getCartsByUserId(int user_id) {
        int cart_id;
        String created_at;
        Carts x = null;
        xSql = "select * from Carts where user_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, user_id);
            rs = ps.executeQuery();
            if (rs.next()) {
                cart_id = rs.getInt(1);
                created_at = rs.getString(3);
                x = new Carts(cart_id, user_id, created_at);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return (x);
    }

    public void deleteCartByUserId(int user_id) {
        xSql = "delete from Carts where user_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, user_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    //cart items
    public List<CartItems> getAllCartItems() {
        int cart_item_id, cart_id, account_id;
        String added_at;
        CartItems x;
        List<CartItems> cartItems = new ArrayList<>();
        xSql = "select * from CartItems";
        try {
            ps = con.prepareStatement(xSql);
            rs = ps.executeQuery();
            while (rs.next()) {
                cart_item_id = rs.getInt(1);
                cart_id = rs.getInt(2);
                account_id = rs.getInt(3);
                added_at = rs.getString(4);
                x = new CartItems(cart_item_id, cart_id, account_id, added_at);
                cartItems.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return cartItems;
    }

    public List<CartItems> getAllCartItemsByCartId(int cart_id) {
        int cart_item_id, account_id;
        String added_at;
        CartItems x;
        List<CartItems> cartItems = new ArrayList<>();
        xSql = "select * from CartItems where cart_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, cart_id);
            rs = ps.executeQuery();
            while (rs.next()) {
                cart_item_id = rs.getInt(1);
                account_id = rs.getInt(3);
                added_at = rs.getString(4);
                x = new CartItems(cart_item_id, cart_id, account_id, added_at);
                cartItems.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return cartItems;
    }

    public void addItemToCart(int cart_id, int acc_id) {
        xSql = "insert into CartItems(cart_id, account_id) values(?, ?)";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, cart_id);
            ps.setInt(2, acc_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void deleteCartItems(int cart_item_id) {
        xSql = "delete from CartItems where cart_item_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, cart_item_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void deleteCartItemByAccountId(int cart_id, int account_id) {
        xSql = "delete from CartItems where cart_id = ? and account_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, cart_id);
            ps.setInt(2, account_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void deleteCartItemsByCartId(int cartId) {
        String sql = "delete from CartItems where cart_id = ?";
        try {
            ps.setInt(1, cartId);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
