/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

public class Users {
    private int user_id;
    private String username, password, email, full_name;
    private boolean isAdmin, isSeller;
    private double balance;
    private String created_at, avt;
    private boolean isRecharge;
    private boolean has_used_first_discount;

    public Users() {
        this.has_used_first_discount = false;
    }

    public Users(int user_id, String username, String password, String email, String full_name, boolean isAdmin, boolean isSeller, double balance, String created_at, String avt, boolean isRecharge, boolean has_used_first_discount) {
        this.user_id = user_id;
        this.username = username;
        this.password = password;
        this.email = email;
        this.full_name = full_name;
        this.isAdmin = isAdmin;
        this.isSeller = isSeller;
        this.balance = balance;
        this.created_at = created_at;
        this.avt = avt;
        this.isRecharge = isRecharge;
        this.has_used_first_discount = has_used_first_discount;
    }

    // Getter & Setter
    public boolean isHas_used_first_discount() {
        return has_used_first_discount;
    }

    public void setHas_used_first_discount(boolean has_used_first_discount) {
        this.has_used_first_discount = has_used_first_discount;
    }

    // Getter/Setter cũ vẫn giữ nguyên
    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getFull_name() {
        return full_name;
    }

    public void setFull_name(String full_name) {
        this.full_name = full_name;
    }

    public boolean isIsAdmin() {
        return isAdmin;
    }

    public void setIsAdmin(boolean isAdmin) {
        this.isAdmin = isAdmin;
    }

    public boolean isIsSeller() {
        return isSeller;
    }

    public void setIsSeller(boolean isSeller) {
        this.isSeller = isSeller;
    }

    public double getBalance() {
        return balance;
    }

    public void setBalance(double balance) {
        this.balance = balance;
    }

    public String getCreated_at() {
        return created_at;
    }

    public void setCreated_at(String created_at) {
        this.created_at = created_at;
    }

    public String getAvt() {
        return avt;
    }

    public void setAvt(String avt) {
        this.avt = avt;
    }

    public boolean isIsRecharge() {
        return isRecharge;
    }

    public void setIsRecharge(boolean isRecharge) {
        this.isRecharge = isRecharge;
    }

    @Override
    public String toString() {
        return "Users{" + "user_id=" + user_id + ", username=" + username + ", password=" + password + ", email=" + email + ", full_name=" + full_name + ", isAdmin=" + isAdmin + ", isSeller=" + isSeller + ", balance=" + balance + ", created_at=" + created_at + ", avt=" + avt + ", isRecharge=" + isRecharge + ", has_used_first_discount=" + has_used_first_discount + '}';
    }

    
}
