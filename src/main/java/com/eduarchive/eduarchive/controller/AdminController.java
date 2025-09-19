package com.eduarchive.eduarchive.controller;

import java.io.File;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;
import java.io.FileInputStream;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import org.springframework.core.io.InputStreamResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.eduarchive.eduarchive.entities.Paper;
import com.eduarchive.eduarchive.entities.Subject;
import com.eduarchive.eduarchive.repositories.PaperRepository;
import com.eduarchive.eduarchive.repositories.SubjectRepository;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Value("${file.upload-dir}")
    private String uploadDir;

    @Autowired
    private PaperRepository paperRepo;

    @Autowired
    private SubjectRepository subjectRepo;

    private final String ADMIN_USERNAME = "admin";
    private final String ADMIN_PASSWORD = "admin123";

    // =================== LOGIN ===================
    @PostMapping("/login")
    public String loginAdmin(@RequestParam String username,
                             @RequestParam String password,
                             HttpSession session,
                             Model model) {
        if (username.equals(ADMIN_USERNAME) && password.equals(ADMIN_PASSWORD)) {
            session.setAttribute("adminlogin", "success");
            return "admin/dashboard";
        } else {
            model.addAttribute("error", "Invalid Admin Credentials");
            return "admin-login";
        }
    }

    // =================== DASHBOARD ===================
    @GetMapping("/dashboard")
    public String showDashboard(Model model) {
        List<Paper> papers = paperRepo.findAll();
        model.addAttribute("papers", papers);
        return "admin/dashboard";
    }

    // =================== UPLOAD PAPER ===================
    @PostMapping("/upload")
    public String uploadPaper(@RequestParam("branch") String branch,
                              @RequestParam("semester") int semester,
                              @RequestParam("subjectName") String subjectName,
                              @RequestParam("papertype") String papertype,
                              @RequestParam("year") int year,
                              @RequestParam("file") MultipartFile file,
                              RedirectAttributes redirectAttributes) throws IOException {

        if (file.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Please select a PDF file to upload.");
            return "redirect:/admin/dashboard";
        }

        try {
            // 1. Check if subject already exists
            Subject subject = subjectRepo.findByNameAndBranchAndSemester(subjectName, branch, semester);
            if (subject == null) {
                subject = new Subject();
                subject.setName(subjectName);
                subject.setBranch(branch);
                subject.setSemester(semester);
                subjectRepo.save(subject);
            }

            // 2. Save file to uploadDir
            String filename = file.getOriginalFilename();
            File dest = new File(uploadDir + File.separator + filename);
            dest.getParentFile().mkdirs();
            file.transferTo(dest);

            // 3. Save paper record
            Paper paper = new Paper();
            paper.setFilename(filename);
            paper.setType(papertype);
            paper.setYear(year);
            paper.setSubject(subject);
            paper.setUploaddate(LocalDateTime.now());
            paperRepo.save(paper);

            redirectAttributes.addFlashAttribute("success", "Paper uploaded successfully!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to upload paper: " + e.getMessage());
        }

        return "redirect:/admin/dashboard";
    }

    // =================== DELETE PAPER ===================
    @PostMapping("/delete/{id}")
    public String deletePaper(@PathVariable Long id) {
        Paper paper = paperRepo.findById(id).orElse(null);
        if (paper != null) {
            File file = new File(uploadDir + File.separator + paper.getFilename());
            if (file.exists()) file.delete();
            paperRepo.delete(paper);
        }
        return "redirect:/admin/dashboard";
    }

    // =================== VIEW PDF ===================
    @GetMapping("/view/{filename:.+}")
    public ResponseEntity<Resource> viewPdf(@PathVariable String filename) throws IOException {
        File file = new File(uploadDir + File.separator + filename);
        if (!file.exists()) {
            return ResponseEntity.notFound().build();
        }

        InputStreamResource resource = new InputStreamResource(new FileInputStream(file));

        String encodedFilename = URLEncoder.encode(file.getName(), StandardCharsets.UTF_8.toString()).replace("+", "%20");

        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "inline; filename=\"" + encodedFilename + "\"")
                .contentLength(file.length())
                .contentType(MediaType.APPLICATION_PDF)
                .body(resource);
    }


}
