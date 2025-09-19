package com.eduarchive.eduarchive.entities;

import java.util.ArrayList;
import java.util.List;

import java.util.HashMap;
import java.util.Map;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Transient;

@Entity
public class Subject {
	
	@Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private String branch;
    private int semester;
    
    @OneToMany(mappedBy = "subject")
    private List<Paper> papers = new ArrayList<>();

    public List<Paper> getPapers() {
        return papers;
    }

    public void setPapers(List<Paper> papers) {
        this.papers = papers;
    }
    
    @Transient
    private Map<String, Paper> papersByType = new HashMap<>();
    
    public Map<String, Paper> getPapersByType() { return papersByType; }
    public void setPapersByType(Map<String, Paper> papersByType) { this.papersByType = papersByType; }

	public Long getId() {
		return id;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getBranch() {
		return branch;
	}
	public void setBranch(String branch) {
		this.branch = branch;
	}
	public int getSemester() {
		return semester;
	}
	public void setSemester(int semester) {
		this.semester = semester;
	}
    

}
