package com.example.demo.model;

import java.time.LocalDate;
import java.util.List;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class CalendarDay {

	private LocalDate date;
	private boolean currentMonth;
	private boolean today;
	private List<Event> events;
	public int getOtherCount() {
		if(events.size() > 2){
			return events.size() - 2;
		}
		return 0;
	}
}