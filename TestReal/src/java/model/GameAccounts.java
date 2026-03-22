/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author OS
 */
public class GameAccounts {
    private int account_id, sell_id;
    private String game_name, username_in_game, password_in_game, description;
    private double price;
    private String img_url, created_at;
    private boolean isSell;
    private String acc_name;
    private double original_price;

    public GameAccounts(int account_id, int sell_id, String game_name, String username_in_game, String password_in_game, String description, double price, String img_url, String created_at, boolean isSell, String acc_name, double original_price) {
        this.account_id = account_id;
        this.sell_id = sell_id;
        this.game_name = game_name;
        this.username_in_game = username_in_game;
        this.password_in_game = password_in_game;
        this.description = description;
        this.price = price;
        this.img_url = img_url;
        this.created_at = created_at;
        this.isSell = isSell;
        this.acc_name = acc_name;
        this.original_price = original_price;
    }

    

    public GameAccounts() {
        
    }

    public int getAccount_id() {
        return account_id;
    }

    public void setAccount_id(int account_id) {
        this.account_id = account_id;
    }

    public int getSell_id() {
        return sell_id;
    }

    public void setSell_id(int sell_id) {
        this.sell_id = sell_id;
    }

    public String getGame_name() {
        return game_name;
    }

    public void setGame_name(String game_name) {
        this.game_name = game_name;
    }

    public String getUsername_in_game() {
        return username_in_game;
    }

    public void setUsername_in_game(String username_in_game) {
        this.username_in_game = username_in_game;
    }

    public String getPassword_in_game() {
        return password_in_game;
    }

    public void setPassword_in_game(String password_in_game) {
        this.password_in_game = password_in_game;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getImg_url() {
        return img_url;
    }

    public void setImg_url(String img_url) {
        this.img_url = img_url;
    }

    public String getCreated_at() {
        return created_at;
    }

    public void setCreated_at(String created_at) {
        this.created_at = created_at;
    }

    public boolean isIsSell() {
        return isSell;
    }

    public void setIsSell(boolean isSell) {
        this.isSell = isSell;
    }
    public String getFormattedPrice() {
        return PriceFormatter.formatCurrency(price);
    }
    public String getDiscountFormattedPrice() {
        return PriceFormatter.formatCurrency(price / 2);
    }
    public String getFormattedOriginalPrice() {
        return PriceFormatter.formatCurrency(original_price);
    }

    public String getAcc_name() {
        return acc_name;
    }

    public void setAcc_name(String acc_name) {
        this.acc_name = acc_name;
    }

    public double getOriginal_price() {
        return original_price;
    }

    public void setOriginal_price(double original_price) {
        this.original_price = original_price;
    }

    @Override
    public String toString() {
        return "GameAccounts{" + "account_id=" + account_id + ", sell_id=" + sell_id + ", game_name=" + game_name + ", username_in_game=" + username_in_game + ", password_in_game=" + password_in_game + ", description=" + description + ", price=" + price + ", img_url=" + img_url + ", created_at=" + created_at + ", isSell=" + isSell + ", acc_name=" + acc_name + ", original_price=" + original_price + '}';
    }
    

    

    
    
    
}
