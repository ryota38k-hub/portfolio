package com.example.demo.repository;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.example.demo.model.Category;


@Repository
public class CategoryRepository {
	
	private final JdbcTemplate jdbcTemplate;
	
	public CategoryRepository(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}
	
	public List<Category> findAll(){
		List<Map<String, Object>> rows = jdbcTemplate.queryForList(
				"SELECT id, name, color FROM categories ORDER BY id");
				
		List<Category> categories = new ArrayList<>();
		for (Map<String, Object> row : rows) {
			Category category = new Category();
			category.setId((Long) row.get("id"));
			category.setName((String) row.get("name"));
			category.setColor((String) row.get("color"));
			categories.add(category);
		}
		return categories;
	}
	
	public void insert(String name,String color) {
		jdbcTemplate.update(
				"INSERT INTO categories (name, color) VALUES(?, ?)",
		        name, color);
	}
	
	public Long findIdByNameAndColor(String name, String color) {
		List<Long> ids;
		if (name == null) {
			ids = jdbcTemplate.queryForList(
					"SELECT id FROM categories WHERE name IS NULL AND color = ?",
					Long.class,color);
		} else {
			ids = jdbcTemplate.queryForList(
					"SELECT id FROM categories WHERE name = ? AND color = ?",
					Long.class, name, color);
		}
		if (ids.isEmpty()) {
			return null;
		}
		return ids.get(0);
	}

}
