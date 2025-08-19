package com.example.jni;

import java.util.List;

public class UserManager {
    static { System.loadLibrary("UserManager"); }
    public native boolean createUser(String username, String password);
    public native boolean deleteUser(String username);
    public native boolean updateUser(String username, String newPassword);
    public native boolean validateWindowsUser(String username, String password);
    public native boolean isWindowsAdmin(String username);
    public native List<String> listAllUsers();
}
