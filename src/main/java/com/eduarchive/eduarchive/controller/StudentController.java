package com.eduarchive.eduarchive.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

import org.springframework.core.io.InputStreamResource;
import org.springframework.core.io.Resource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.eduarchive.eduarchive.entities.Paper;
import com.eduarchive.eduarchive.entities.Subject;
import com.eduarchive.eduarchive.entities.Student;
import com.eduarchive.eduarchive.repositories.PaperRepository;
import com.eduarchive.eduarchive.repositories.StudentRepository;
import com.eduarchive.eduarchive.repositories.SubjectRepository;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/student")
public class StudentController {
    
    private String uploadDir = "C:\\EduArchiveUploads";

    @Autowired
    private StudentRepository studentRepo;

    @Autowired
    private SubjectRepository subjectRepo;

    @Autowired
    private PaperRepository paperRepo;

    @PostMapping("/login")
    public String loginStudent(@RequestParam String studentnumber,
                               @RequestParam String password,
                               HttpSession session,
                               Model model) {

        Student student = studentRepo.findByStudentnumberAndPassword(studentnumber, password);

        if (student != null) {
            session.setAttribute("loggedInStudent", student);
            return "student/filter"; 
        } else {
            model.addAttribute("error", "Invalid credentials");
            return "student-login";
        }
    }

    @PostMapping("/filter")
    public String filterSubjects(@RequestParam String branch,
                                 @RequestParam int semester,
                                 Model model) {

        
        List<Subject> subjects = subjectRepo.findByBranchAndSemester(branch, semester);

        Map<Long, Map<String, Paper>> subjectPapersMap = new HashMap<>();

        for (Subject subject : subjects) {
            Map<String, Paper> papersByType = new HashMap<>();
            papersByType.put("MSE", paperRepo.findBySubjectAndType(subject, "MSE").stream().findFirst().orElse(null));
            papersByType.put("MSIE", paperRepo.findBySubjectAndType(subject, "MSIE").stream().findFirst().orElse(null));
            papersByType.put("ESE", paperRepo.findBySubjectAndType(subject, "ESE").stream().findFirst().orElse(null));

            subjectPapersMap.put(subject.getId(), papersByType);
        }

        model.addAttribute("subjects", subjects);
        model.addAttribute("subjectPapersMap", subjectPapersMap);
        model.addAttribute("branch", branch);
        model.addAttribute("semester", semester);

        return "student/subjects";
    }
    
    @GetMapping("/view/{filename:.+}")
    public ResponseEntity<Resource> viewPaper(@PathVariable String filename) throws IOException {
        File file = new File(uploadDir + File.separator + filename);
        if (!file.exists()) {
            return ResponseEntity.notFound().build();
        }

        InputStreamResource resource = new InputStreamResource(new FileInputStream(file));

        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "inline; filename=\"" + file.getName() + "\"")
                .contentType(MediaType.APPLICATION_PDF)
                .body(resource);
    }
}
