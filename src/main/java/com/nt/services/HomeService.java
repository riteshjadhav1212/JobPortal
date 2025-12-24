package com.nt.services;
import java.util.function.Supplier;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;

import com.nt.dao.HomeDao;
import com.nt.entity.Student;
@Controller
public class HomeService{
	@Autowired
	private HomeDao homeDao;

	public boolean registerService(Student student) {
		
		Supplier<String> s =()->String.valueOf((int) (Math.random()*10000));
		
		student.setPassword(s.get());
		
		return homeDao.registerUser(student);		
	}
	public boolean loginUser(String emailId, String password) {
		return homeDao.loginUser(emailId, password);
}

}
