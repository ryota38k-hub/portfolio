package com.example.demo.repository;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.example.demo.model.Event;

@Repository
public class EventRepository {

	private final JdbcTemplate jdbcTemplate;

	public EventRepository(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	public void insert(Event event) {
		String sql = "INSERT INTO events (title, event_date, start_time, end_time, all_day, category_id, created_by) VALUES (?, ?, ?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql,
				event.getTitle(),
				event.getEventDate(), 
				event.getStartTime(),
				event.getEndTime(), 
				event.isAllDay(),
				event.getCategoryId(),
				event.getCreatedBy());

	}
}
