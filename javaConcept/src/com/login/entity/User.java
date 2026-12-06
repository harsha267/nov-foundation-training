package com.login.entity;
import com.login.enums.Role;

public class User {
    private long id;
    private String username;
    private String password;
    private Role role;
    private boolean isActive;

    public User(long id,String username,String password,Role role,boolean isActive){
        this.id=id;
        this.username=username;
        this.password=password;
        this.role=role;
        this.isActive=isActive;
    }
    public long getId(){
        return id;
    }
    public String getUsername(){
        return username;
    }
    public String getPassword(){
        return password;
    }
    public Role getRole(){
        return role;
    }
    public boolean getActive(){
        return isActive;
    }
    public void setId(long id){
        this.id=id;
    }
    public void setUsername(String username){
        this.username=username;
    }
    public void setPassword(String password){
        this.password=password;
    }
    public void setRole(Role role){
        this.role=role;
    }
    public void setActive(boolean isActive){
        this.isActive=isActive;
    }
    @Override
    public String toString(){
        return "User{" +
                "id=" + id +
                ", username='" + username + '\'' +
                ", password='" + password + '\'' +
                ", role=" + role +
                ", isActive=" + isActive +
                '}';
    }
}
