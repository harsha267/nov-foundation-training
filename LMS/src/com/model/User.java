package com.model;
import com.enums.Role;
public class User {
    private long id;
    private String username;
    private String password;
    private Role role;
    private boolean isactive;

    public User() {
    }

    public User(long id, String username, Role role, String password, boolean isactive) {
        this.id = id;
        this.username = username;
        this.role = role;
        this.password = password;
        this.isactive = isactive;
    }

    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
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

    public Role getRole() {
        return role;
    }

    public void setRole(Role role) {
        this.role = role;
    }

    public boolean isactive() {
        return isactive;
    }

    public void setActive(boolean active) {
        isactive = active;
    }

    @Override
    public String toString() {
        return "User{" +
                "id=" + id +
                ", username='" + username + '\'' +
                ", password='" + password + '\'' +
                ", role=" + role +
                ", isActive=" + isactive +
                '}';
    }
}
