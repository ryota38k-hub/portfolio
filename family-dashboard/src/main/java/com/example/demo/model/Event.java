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
	private boolean allDay;
	private Long categoryId;
	private Long createdBy;
}