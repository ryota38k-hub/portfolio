package com.example.demo;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MainController {

	@GetMapping("/")
	public String main(HttpSession session) {
		if (session.getAttribute("loginUser") == null) {
			return "redirect:/login";
		}
		return "main";
	}
}