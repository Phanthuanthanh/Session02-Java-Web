package com.example.b4.controller;

import com.example.b4.model.Event;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/events")
public class EventController {

    private List<Event> getMockData() {
        List<Event> results = new ArrayList<>();
        results.add(new Event(1, "Hội thảo Spring Framework 2026", "2026-06-15", 250000.0, 50));
        results.add(new Event(2, "Workshop <script>alert('xss')</script>", "2026-07-20", 0.0, 0));
        results.add(new Event(3, "Tech Summit Hà Nội", "2026-08-10", 1500000.0, 5));
        return results;
    }

    @GetMapping("/search")
    public String search(@RequestParam(value = "keyword", required = false, defaultValue = "") String keyword,
                         Model model) {

        List<Event> filtered = getMockData().stream()
                .filter(e -> e.getName().toLowerCase().contains(keyword.toLowerCase()))
                .collect(Collectors.toList());

        model.addAttribute("events", filtered);
        model.addAttribute("keyword", keyword);
        model.addAttribute("totalFound", filtered.size());

        return "events/search";
    }

    @GetMapping("/{id}/book")
    public String bookEvent(@PathVariable("id") int id, Model model) {
        model.addAttribute("message", "Đã ghi nhận đặt vé cho mã: " + id);
        return "forward:/events/search";
    }
}