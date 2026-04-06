package com.example.btth.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class StudentCardController {

    @GetMapping("/student-card")
    public String showCard(@RequestParam(value = "msv", required = false) String msv, Model model) {
        if (msv == null || msv.isEmpty()) {
            return "student-card";
        }

        if ("SV001".equalsIgnoreCase(msv)) {
            populateModel(model, "SV001", "Nguyễn Văn An", "Công nghệ thông tin", 3, 8.5);
        } else if ("SV002".equalsIgnoreCase(msv)) {
            populateModel(model, "SV002", "Trần Thị Bình", "Kinh tế", 2, 7.2);
        } else if ("SV003".equalsIgnoreCase(msv)) {
            populateModel(model, "SV003", "Lê Minh Cường", "Công nghệ thông tin", 4, 3.8);
        } else {
            model.addAttribute("errorMessage", "Không tìm thấy sinh viên với mã " + msv);
        }

        return "student-card";
    }

    private void populateModel(Model model, String id, String name, String faculty, int year, double gpa) {
        model.addAttribute("studentId", id);
        model.addAttribute("studentName", name);
        model.addAttribute("faculty", faculty);
        model.addAttribute("year", year);
        model.addAttribute("gpa", gpa);
    }
}