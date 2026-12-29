package com.example.demo.model;

import java.time.LocalDate;
import java.time.LocalTime;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Event {

	private Long id;
	private String title;
	private LocalDate eventDate;
	private LocalTime startTime;
	private LocalTime endTime;
	private Long categoryId;
	private String categoryColor;
	private Long createdBy;
	
	public String getTimeText() {
		if (startTime == null && endTime == null) {
			return "終日";
		}
		if (endTime == null) {
			return startTime + "～";
		}
		if (startTime == null) {
			return "～" + endTime;
		}
		return startTime + "～" + endTime;
	}
}