/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author OS
 */
public class OrderDetails {

    private int order_detail_id, order_id, account_id;
    private double price;

    public OrderDetails() {
    }

    public OrderDetails(int order_detail_id, int order_id, int account_id, double price) {
        this.order_detail_id = order_detail_id;
        this.order_id = order_id;
        this.account_id = account_id;
        this.price = price;
    }

    public int getOrder_detail_id() {
        return order_detail_id;
    }

    public void setOrder_detail_id(int order_detail_id) {
        this.order_detail_id = order_detail_id;
    }

    public int getOrder_id() {
        return order_id;
    }

    public void setOrder_id(int order_id) {
        this.order_id = order_id;
    }

    public int getAccount_id() {
        return account_id;
    }

    public void setAccount_id(int account_id) {
        this.account_id = account_id;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getFormattedPrice() {
        return PriceFormatter.formatCurrency(price);
    }
    
    public String getDiscountFormattedPrice() {
        return PriceFormatter.formatCurrency(price / 2);
    }
    
    @Override
    public String toString() {
        return "OrderDetails{" + "order_detail_id=" + order_detail_id + ", order_id=" + order_id + ", account_id=" + account_id + ", price=" + price + '}';
    }

}
