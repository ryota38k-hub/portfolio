package com.example.demo.controller;

import jakarta.servlet.http.HttpSession;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.model.User;
import com.example.demo.repository.UserRepository;

@Controller
public class AuthController {

	private final UserRepository userRepository;
	private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

	public AuthController(UserRepository userRepository) {
		this.userRepository = userRepository;
	}

	@GetMapping("/register")
	public String registerForm() {
		return "register";
	}

	@PostMapping("/register")
	public String register(
			@RequestParam String name,
			@RequestParam String loginId,
			@RequestParam String password,
			Model model) {
		if (name.isBlank() || loginId.isBlank() || password.isBlank()) {
			model.addAttribute("error", "すべての項目を入力してください");
			return "register";
		}
		if (userRepository.count() >= 2) {
			model.addAttribute("error", "登録できる人数の上限に達しています");
			return "register";
		}
		if (userRepository.findByLoginId(loginId) != null) {
			model.addAttribute("error", "そのログインIDはすでに使われています");
			return "register";
		}
		User user = new User(null, name, loginId, passwordEncoder.encode(password));
		userRepository.insert(user);
		return "redirect:/login";
	}

	@GetMapping("/login")
	public String loginForm() {
		return "login";
	}

	@PostMapping("/login")
	public String login(
			@RequestParam String loginId,
			@RequestParam String password,
			HttpSession session,
			Model model) {
		User user = userRepository.findByLoginId(loginId);
		if (user == null || !passwordEncoder.matches(password, user.getPassword())) {
			model.addAttribute("error", "IDまたはパスワードが違います");
			return "login";
		}
		session.setAttribute("loginUser", user);
		return "redirect:/";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/login";
	}
}