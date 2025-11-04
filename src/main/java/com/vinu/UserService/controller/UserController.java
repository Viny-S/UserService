package com.vinu.UserService.controller;

import com.vinu.UserService.model.User;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/users")
public class UserController {

    public final List<User> users = new ArrayList<>(List.of(
            new User("1", "Vinu")
    ));

    @GetMapping
    public List<User> getAllUsers(){
        return users;
    }

    @GetMapping("/{id}")
    public User getUserByID(@PathVariable String id){
        return users.stream()
                .filter(user -> user.getId().equals(id))
                .findFirst()
                .orElse(null);
    }

    @PostMapping
    public User addNewUser(@RequestBody User newUser){
        users.add(newUser);
        return newUser;
    }

    @DeleteMapping("/{id}")
    public String deleteUser(@PathVariable String id){
        boolean removed = users.removeIf( user -> user.getId().equals(id));
        return removed ? "User Deleted" : "User Not Found";
    }

    @GetMapping("/health")
    public Map<String, String> getSystemHealth(){
        return Map.of("Status", "UP");
    }
}
