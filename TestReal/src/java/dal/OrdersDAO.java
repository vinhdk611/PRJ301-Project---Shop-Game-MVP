/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import model.Orders;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.OrderDetails;
/**
 *
 * @author OS
 */
public class OrdersDAO extends MyDAO {

    //order
    public int addOrder(int user_id) {
    int generatedId = -1;
    String xSql = "insert into Orders(user_id) values (?)"; 
    try {
        // Tạo PreparedStatement và bật RETURN_GENERATED_KEYS
        ps = con.prepareStatement(xSql, Statement.RETURN_GENERATED_KEYS);
        ps.setInt(1, user_id);
        ps.executeUpdate();

        // Lấy ra khóa tự sinh
        try (ResultSet rs = ps.getGeneratedKeys()) {
            if (rs.next()) {
                generatedId = rs.getInt(1); // lấy order_id vừa tạo
            }
        }

        ps.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
    return generatedId;
}


    

    public Orders getAddOrderById(int order_id) {
        int user_id;
        String order_date;
        double total;
        Orders x = null;
        xSql = "select * from Orders where order_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, order_id);
            rs = ps.executeQuery();
            if (rs.next()) {
                user_id = rs.getInt(2);
                order_date = rs.getString(3);
                total = rs.getDouble(4);
                x = new Orders(order_id, user_id, order_date, total);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return (x);
    }

    public void updateTotal(double total, int order_id) {
        xSql = "update Orders set total = ? where order_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setDouble(1, total);
            ps.setInt(2, order_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Orders> getAllOrdersByUserID(int user_id) {
        int order_id;
        String order_date;
        double total;
        Orders x;
        List<Orders> list = new ArrayList<>();
        xSql = "select * from Orders where user_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, user_id);
            rs = ps.executeQuery();
            while (rs.next()) {
                order_id = rs.getInt(1);
                order_date = rs.getString(3);
                total = rs.getDouble(4);
                x = new Orders(order_id, user_id, order_date, total);
                list.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    public void deleteOrder(int order_id){
        xSql = "delete from Orders where order_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, order_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    //order detail

    public void addOrderDetail(int order_id, int account_id, double price) {
        xSql = "insert into OrderDetails(order_id, account_id, price) values(?, ?, ?)";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, order_id);
            ps.setInt(2, account_id);
            ps.setDouble(3, price);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<OrderDetails> getAllOrderDetailsByOrderId(int order_id) {
        int order_detail_id, account_id;
        double price;
        OrderDetails x;
        List<OrderDetails> list = new ArrayList<>();
        xSql = "select * from OrderDetails where order_id = ?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, order_id);
            rs = ps.executeQuery();
            while (rs.next()) {
                order_detail_id = rs.getInt(1);
                account_id = rs.getInt(3);
                price = rs.getDouble(4);
                x = new OrderDetails(order_detail_id, order_id, account_id, price);
                list.add(x);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    public void deleteOrderDetailByOrderId(int order_id){
        xSql = "delete from OrderDetails where order_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, order_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public void deleteOrderDetail(int order_detail_id){
        xSql = "delete from OrderDetails where order_detail_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, order_detail_id);
            ps.executeUpdate();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public OrderDetails getOrderDetailsById(int order_detail_id) {
        int order_id, account_id;
        double price;
        OrderDetails x = null;
        xSql = "select * from OrderDetails where order_detail_id=?";
        try {
            ps = con.prepareStatement(xSql);
            ps.setInt(1, order_detail_id);
            rs = ps.executeQuery();
            if (rs.next()) {
                order_id = rs.getInt(2);
                account_id = rs.getInt(3);
                price = rs.getDouble(4);
                x = new OrderDetails(order_detail_id, order_id, account_id, price);
            }
            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return (x);
    }

    
    

}
