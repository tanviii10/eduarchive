package com.eduarchive.eduarchive.repositories;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.eduarchive.eduarchive.entities.Subject;

@Repository
public interface SubjectRepository extends JpaRepository<Subject, Long>{
	
	 List<Subject> findByBranchAndSemester(String branch, int semester);
	 
	 Subject findByNameAndBranchAndSemester(String name, String branch, int semester);
	
}
