package com.nt.dao;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import com.nt.entity.Student;
@Controller
public class HomeDao {
	@Autowired
	private JdbcTemplate jdbcTemplate;
	
	public boolean registerUser(Student s) {
		Object[] args= {s.getFullName(),s.getEmailId(),s.getCourse(),s.getContactNo(),s.getEducation(),s.getPassword()};
		
		int result=jdbcTemplate.update("insert into student values(?,?,?,?,?,?)",args);
		if (result == 1) {
			
			return true;
		} else {
			return false;
		}
		
		}
	public boolean loginUser(String emailId, String pw) {
		Object[] args = {emailId, pw};
	int result = jdbcTemplate.queryForObject("select count(*) from student where emailId =? && password=?", args, Integer.class);
		
	if (result == 1) {
		
		return true;
	} else {
		return false;
	}
	}

}
