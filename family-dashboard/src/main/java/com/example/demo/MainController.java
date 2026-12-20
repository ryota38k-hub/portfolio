package com.example.demo;

import java.time.DateTimeException;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.model.CalendarDay;
import com.example.demo.model.Event;
import com.example.demo.repository.EventRepository;

@Controller
public class MainController {
	
	private final EventRepository eventRepository;
	
	public MainController(EventRepository eventRepository) {
		this.eventRepository = eventRepository;
	}

	@GetMapping("/")
	public String main(
			@RequestParam(required = false) Integer year,
			@RequestParam(required = false) Integer month,
			Model model) {

		LocalDate today = LocalDate.now(ZoneId.of("Asia/Tokyo"));
		YearMonth displayMonth = YearMonth.from(today);

		if (year != null && month != null) {
			try {
				displayMonth = YearMonth.of(year, month);
			} catch (DateTimeException e) {
				displayMonth = YearMonth.from(today);
			}
		}

		
		LocalDate firstDay = displayMonth.atDay(1);
		int offset = firstDay.getDayOfWeek().getValue() % 7;
		LocalDate firstDate = firstDay.minusDays(offset);

		List<CalendarDay> calendarDays = new ArrayList<>();

		for (int i = 0; i < 42; i++) {
			LocalDate date = firstDate.plusDays(i);
			boolean currentMonth = YearMonth.from(date).equals(displayMonth);
			boolean todayFlag = date.equals(today);

			calendarDays.add(new CalendarDay(date, currentMonth, todayFlag, new ArrayList<>()));
		}
		
		LocalDate lastData = firstDate.plusDays(41);
		List<Event> events = eventRepository.findBetween(firstDate,lastData);
		

		for(Event event : events) {
			for (CalendarDay day : calendarDays) {
				if (day.getDate().equals(event.getEventDate())) {
					day.getEvents().add(event);
				}
			}
		}
		
		model.addAttribute("calendarDays", calendarDays);
		
		
		model.addAttribute("displayYear", displayMonth.getYear());
		model.addAttribute("displayMonth", displayMonth.getMonthValue());
		
		YearMonth previousMonth = displayMonth.minusMonths(1);
		YearMonth nextMonth = displayMonth.plusMonths(1);

		model.addAttribute("previousYear", previousMonth.getYear());
		model.addAttribute("previousMonth", previousMonth.getMonthValue());
		model.addAttribute("nextYear", nextMonth.getYear());
		model.addAttribute("nextMonth", nextMonth.getMonthValue());

		return "main";
	}
}