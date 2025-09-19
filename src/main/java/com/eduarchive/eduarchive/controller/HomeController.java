package com.eduarchive.eduarchive.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {
	
	 @GetMapping("/")
	    public String showIndexPage() {
	        return "index"; 
	    }

	    @GetMapping("/student-login")
	    public String showStudentLoginPage() {
	        return "student-login"; 
	    }

	    @GetMapping("/admin-login")
	    public String showAdminLoginPage() {
	        return "admin-login"; 
	    }

}
