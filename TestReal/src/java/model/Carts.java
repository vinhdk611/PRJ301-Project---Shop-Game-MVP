/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author OS
 */
public class Carts {
    private int cart_id, user_id;
    private String created_at;

    public Carts() {
    }

    public Carts(int cart_id, int user_id, String created_at) {
        this.cart_id = cart_id;
        this.user_id = user_id;
        this.created_at = created_at;
    }

    public int getCart_id() {
        return cart_id;
    }

    public void setCart_id(int cart_id) {
        this.cart_id = cart_id;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public String getCreated_at() {
        return created_at;
    }

    public void setCreated_at(String created_at) {
        this.created_at = created_at;
    }

    @Override
    public String toString() {
        return "Carts{" + "cart_id=" + cart_id + ", user_id=" + user_id + ", created_at=" + created_at + '}';
    }
    
    
}
