package com.example.demo.repository;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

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
		String sql = "INSERT INTO events (title, event_date, start_time, end_time, category_id, created_by) VALUES (?, ?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql,
				event.getTitle(),
				event.getEventDate(),
				event.getStartTime(),
				event.getEndTime(),
				event.getCategoryId(),
				event.getCreatedBy());

	}
	
	public void update(Event event) {
		jdbcTemplate.update(
				"UPDATE events SET title = ?,event_date = ?, start_time = ?, end_time = ? WHERE id = ?",
				event.getTitle(),
				event.getEventDate(),
				event.getStartTime(),
				event.getEndTime(),
				event.getId());
	}
	
	public void delete(Long id) {
		jdbcTemplate.update(
				"DELETE FROM events WHERE id = ?", id);
	}

	public List<Event> findBetween(LocalDate start, LocalDate end) {
		String sql = "SELECT events.id, events.title, events.event_date, events.start_time, events.end_time, events.category_id, events.created_by, categories.color AS category_color FROM events "
				+ "LEFT JOIN categories ON events.category_id = categories.id "
				+ "WHERE events.event_date BETWEEN ? AND ? ORDER BY events.event_date, events.id";

		List<Map<String, Object>> rows = jdbcTemplate.queryForList(sql, start, end);

		List<Event> events = new ArrayList<>();
		for (Map<String, Object> row : rows) {
			Event event = new Event();

			event.setId(((Number) row.get("id")).longValue());
			event.setTitle((String) row.get("title"));
			event.setEventDate(((java.sql.Date) row.get("event_date")).toLocalDate());

			java.sql.Time startSql = (java.sql.Time) row.get("start_time");
			java.sql.Time endSql = (java.sql.Time) row.get("end_time");
			if (startSql != null) {
				event.setStartTime(startSql.toLocalTime());
			}
			if (endSql != null) {
				event.setEndTime(endSql.toLocalTime());
			}

			event.setCategoryId((Long) row.get("category_id"));
			event.setCategoryColor((String) row.get("category_color"));
			event.setCreatedBy(((Number) row.get("created_by")).longValue());

			events.add(event);
		}
		return events;
	    }

	public Event findById(Long id) {
		String sql = "SELECT id, title, event_date, start_time, end_time, category_id, created_by FROM events WHERE id = ?";
		List<Map<String, Object>> rows = jdbcTemplate.queryForList(sql, id);
		if (rows.isEmpty()) {
			return null;
		}
		Map<String, Object> row = rows.get(0);
		Event event = new Event();

		event.setId(((Number) row.get("id")).longValue());
		event.setTitle((String) row.get("title"));
		event.setEventDate(((java.sql.Date) row.get("event_date")).toLocalDate());

		java.sql.Time startSql = (java.sql.Time) row.get("start_time");
		java.sql.Time endSql = (java.sql.Time) row.get("end_time");
		if (startSql != null) {
			event.setStartTime(startSql.toLocalTime());

		}
		if (endSql != null) {
			event.setEndTime(endSql.toLocalTime());
		}

		event.setCategoryId((Long) row.get("category_id"));
		event.setCreatedBy(((Number) row.get("created_by")).longValue());

		return event;
	}
}
