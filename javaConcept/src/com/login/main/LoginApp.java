package com.login.main;
import com.login.service.AuthService;
import java.util.*;

public class LoginApp {
    public static void main(String[] args){
        Scanner sc = new Scanner(System.in);
        AuthService authService = new AuthService();
        while(true) {
            IO.println("0. To exit");
            IO.println("1. To Login");
            IO.println("2. To SignUp as Learner");
            IO.println("3. To Reset password");
            int input = sc.nextInt();
            if (input == 0) {
                System.out.println("Existing......");
                break;
            }
            switch (input) {
                case 1:
                    IO.println("Enter username:");
                    String username = sc.next();
                    IO.println("Enter password:");
                    String password = sc.next();
                    boolean isValid = authService.processLogin(username, password);
                    if (isValid) {
                        IO.println("Welcome " + username);
                        break;
                    } else {
                        IO.println("Invalid credentails... ");
                        break;
                    }
                case 2:
                    IO.println("sign up comes here ");
                    break;
                case 3:
                    IO.println("Password reset comes here ");
                    break;
                default:
                    IO.println("Invalid option, try again");
                    break;
            }
        }
    }
}
