package model;

public class Feedbacks {
    private int feedback_id;
    private int user_id;
    private int rating;
    private String comment;
    private String created_at;
    private boolean is_approved;
    private Users user;
    private boolean is_home;

    public Feedbacks() {
    }

    public Feedbacks(int feedback_id, int user_id, int rating, String comment, String created_at, boolean is_approved, boolean is_home, Users user) {
        this.feedback_id = feedback_id;
        this.user_id = user_id;
        this.rating = rating;
        this.comment = comment;
        this.created_at = created_at;
        this.is_approved = is_approved;
        this.user = user;
        this.is_home = is_home;
    }

    public int getFeedback_id() {
        return feedback_id;
    }

    public void setFeedback_id(int feedback_id) {
        this.feedback_id = feedback_id;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public String getCreated_at() {
        return created_at;
    }

    public void setCreated_at(String created_at) {
        this.created_at = created_at;
    }

    public boolean isIs_approved() {
        return is_approved;
    }

    public void setIs_approved(boolean is_approved) {
        this.is_approved = is_approved;
    }

    public Users getUser() {
        return user;
    }

    public void setUser(Users user) {
        this.user = user;
    }

    public boolean isIs_home() {
        return is_home;
    }

    public void setIs_home(boolean is_home) {
        this.is_home = is_home;
    }

    @Override
    public String toString() {
        return "Feedbacks{" + "feedback_id=" + feedback_id + ", user_id=" + user_id + ", rating=" + rating + ", comment=" + comment + ", created_at=" + created_at + ", is_approved=" + is_approved + ", user=" + user + ", is_home=" + is_home + '}';
    }
    
}
