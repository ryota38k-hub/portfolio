package com.example.demo.controller;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.format.DateTimeParseException;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.model.Event;
import com.example.demo.model.User;
import com.example.demo.repository.EventRepository;
import com.example.demo.repository.UserRepository;



@Controller

public class EventController {
	private final EventRepository eventRepository;
	private final UserRepository userRepository;

	public EventController(EventRepository eventRepository,
			UserRepository userRepository) {
		this.eventRepository = eventRepository;
		this.userRepository = userRepository;
	}

	@GetMapping("/events/new")
	public String newEvent(@RequestParam(required = false)String date,
			HttpSession session, Model model) {

		if (session.getAttribute("loginUser") == null) {
			return "redirect:/login?reason=addEvent";
		}
		
		LocalDate initialDate = LocalDate.now(ZoneId.of("Asia/Tokyo"));
		if(date != null) {
			try {
				initialDate = LocalDate.parse(date);
			} catch (DateTimeParseException e) {
				//日付に直せなかったので、今日のままにする
			}
	    }
		model.addAttribute("initialDate", initialDate);
		return "event-form";
	}

	@PostMapping("/events")
	public String create(@RequestParam String title,
			@RequestParam String eventDate,
			@RequestParam(required = false)String startTime,
			@RequestParam(required = false)String endTime,
			HttpSession session,Model model) {

		User loginUser = (User) session.getAttribute("loginUser");
		if (loginUser == null) {
			return "redirect:/login?reason=addEvent";
		}

		LocalDate date;
		try {
			date = LocalDate.parse(eventDate);
		} catch (DateTimeParseException e) {
			return "redirect:/events/new";
		}

		if (title.isEmpty()) {
			return "redirect:/events/new";
		}

		LocalTime start = toTime(startTime);
		LocalTime end = toTime(endTime);
		
		if (start != null && end != null && end.isBefore(start)) {
			model.addAttribute("initialDate",date);
			model.addAttribute("error","終了時刻は開始時刻以降にしてください");
			return "event-form";
		}
		
		Event event = new Event();

		event.setTitle(title);
		event.setEventDate(date);
		event.setStartTime(toTime(startTime));
		event.setEndTime(toTime(endTime));
		event.setCreatedBy(loginUser.getId());

		eventRepository.insert(event);

		return "redirect:/?year=" + date.getYear() + "&month=" + date.getMonthValue();
	}
	
	private LocalTime toTime(String text) {
		if (text == null || text.isEmpty()) {
			return null;
		}
		try {
			return LocalTime.parse(text);
		} catch (DateTimeParseException e) {
			return null;
		}
	}
	
	@GetMapping("/events/detail")
	public String detail(@RequestParam Long id,
			@RequestParam(required = false)Integer year,
			@RequestParam(required = false)Integer month,
			Model model) {
	Event event = eventRepository.findById(id);
	if (event == null) {
		return "redirect:/";
	}
	
	int backYear;
	if (year == null) {
		backYear = event.getEventDate().getYear();
	} else {
		backYear = year;
	}
	
	int backMonth;
	if (month == null) {
		backMonth = event.getEventDate().getMonthValue();
	} else {
		backMonth = month;
	}
	
	String creatorName = userRepository.findNameById(event.getCreatedBy());
	model.addAttribute("creatorName",creatorName);
	model.addAttribute("event", event);
	model.addAttribute("backYear",backYear);
	model.addAttribute("backMonth",backMonth);
	return"event-detail";
	
	}
	@GetMapping("/events/edit")
	public String edit(@RequestParam Long id,
			HttpSession session,Model model) {
		
		if(session.getAttribute("loginUser") == null) {
			return "redirect:/login?reason=addEvent";
		}
		
		Event event = eventRepository.findById(id);
		if (event == null) {
			return "redirect:/";
		}
		
		model.addAttribute("event",event);
		return "event-edit";
	}
	
	@PostMapping("/events/edit")
	public String update(@RequestParam Long id,
			@RequestParam String title,
			@RequestParam String eventDate,
			@RequestParam (required = false)String startTime,
			@RequestParam (required = false)String endTime,
			HttpSession session,Model model) {
		
		if (session.getAttribute("loginUser")== null) {
			return "redirect:/login?reason=addEvent";
		}
		
		LocalDate date;
		try {
			date = LocalDate.parse(eventDate);
		} catch (DateTimeParseException e) {
			return "redirect:/events/edit?id=" + id;
		}
		
		if(title.isEmpty()) {
			return"redirect:/events/edit?id=" + id;
		}
		
		LocalTime start = toTime(startTime);
		LocalTime end = toTime(endTime);
		
		Event event = new Event();
		event.setId(id);
		event.setTitle(title);
		event.setEventDate(date);
		event.setStartTime(start);
		event.setEndTime(end);
		
		if (start != null && end != null && end.isBefore(start)) {
			model.addAttribute("event",event);
			model.addAttribute("error","終了時刻は開始時刻以降にしてください");
			return "event-edit";
		}

		eventRepository.update(event);
		
		return "redirect:/?year=" + date.getYear() + "&month=" + date.getMonthValue();
	}
	
	@PostMapping("/events/delete")
	public String delete(@RequestParam Long id,HttpSession session) {
		
		if(session.getAttribute("loginUser") == null) {
			return "redirect:/login?reason=addEvent";
		}
		
		Event event = eventRepository.findById(id);
		if (event == null) {
			return "redirect:/";
		}
		
		eventRepository.delete(id);
		
		return "redirect:/?year=" + event.getEventDate().getYear()
				+"&month=" + event.getEventDate().getMonthValue();
	}
}