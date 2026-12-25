package com.example.demo.repository;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.example.demo.model.User;

@Repository
public class UserRepository {

	private final JdbcTemplate jdbcTemplate;

	public UserRepository(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	public void insert(User user) {
		jdbcTemplate.update(
				"INSERT INTO users (name, login_id, password) VALUES (?, ?, ?)",
				user.getName(), user.getLoginId(), user.getPassword());
	}

	public User findByLoginId(String loginId) {
		List<User> users = jdbcTemplate.query(
				"SELECT id, name, login_id, password FROM users WHERE login_id = ?",
				(rs, rowNum) -> new User(
						rs.getLong("id"),
						rs.getString("name"),
						rs.getString("login_id"),
						rs.getString("password")),
				loginId);
		return users.isEmpty() ? null : users.get(0);
	}

	public int count() {
		Integer count = jdbcTemplate.queryForObject(
				"SELECT COUNT(*) FROM users", Integer.class);
		return count == null ? 0 : count;
	}
	
	public String findNameById(Long id) {
		List<String> names = jdbcTemplate.queryForList(
				"SELECT name FROM users WHERE id = ?",String.class, id);
		if (names.isEmpty()) {
			return null;
		}
		return names.get(0);
	}
	
}