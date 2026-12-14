package com.example.demo.model;

import java.time.LocalDate;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class CalendarDay {

	private LocalDate date;
	private boolean currentMonth;
	private boolean today;
}