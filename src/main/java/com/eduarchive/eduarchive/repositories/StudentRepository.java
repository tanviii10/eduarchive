package com.eduarchive.eduarchive.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.eduarchive.eduarchive.entities.Student;

@Repository
public interface StudentRepository extends JpaRepository<Student, String>{
	Student findByStudentnumberAndPassword(String studentnumber, String password);

}
