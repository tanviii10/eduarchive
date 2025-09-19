package com.eduarchive.eduarchive.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.eduarchive.eduarchive.entities.Paper;
import com.eduarchive.eduarchive.entities.Subject;

@Repository
public interface PaperRepository extends JpaRepository<Paper, Long>{
	
	List<Paper> findBySubject(Subject subject);
	List<Paper> findBySubjectAndType(Subject subject, String type);
	List<Paper> findAllByOrderByUploaddateDesc();

}
