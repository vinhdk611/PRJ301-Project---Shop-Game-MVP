/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author OS
 */
public class CartItems {
    private int cart_item_id, cart_id, account_id;
    private String added_at;

    public CartItems() {
    }

    public CartItems(int cart_item_id, int cart_id, int account_id, String added_at) {
        this.cart_item_id = cart_item_id;
        this.cart_id = cart_id;
        this.account_id = account_id;
        this.added_at = added_at;
    }

    public int getCart_item_id() {
        return cart_item_id;
    }

    public void setCart_item_id(int cart_item_id) {
        this.cart_item_id = cart_item_id;
    }

    public int getCart_id() {
        return cart_id;
    }

    public void setCart_id(int cart_id) {
        this.cart_id = cart_id;
    }

    public int getAccount_id() {
        return account_id;
    }

    public void setAccount_id(int account_id) {
        this.account_id = account_id;
    }

    public String getAdded_at() {
        return added_at;
    }

    public void setAdded_at(String added_at) {
        this.added_at = added_at;
    }

    @Override
    public String toString() {
        return "CartItems{" + "cart_item_id=" + cart_item_id + ", cart_id=" + cart_id + ", account_id=" + account_id + ", added_at=" + added_at + '}';
    }
    
}
