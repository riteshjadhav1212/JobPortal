package com.nt.controller;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import com.nt.entity.Student;
import com.nt.services.HomeService;

@Controller
public class HomeController {
	
	@Autowired
	private HomeService homeService;

	@RequestMapping("/")
	public String indexPage() {
		System.out.println("index method");
		return "index";
	}

	@RequestMapping("/registerpage")
	public String registerPage() {
		System.out.println(" registerpage method");
		return "register";
	}

	@RequestMapping("/register")
	public String registerUser(@ModelAttribute Student student) {
		System.out.println("mydata"+student);
		homeService.registerService(student);
		
		return "login";
	}

	@RequestMapping("/loginpage")
	public String loginPage() {
//		System.out.println("loginpage method");
		return "login";
	}
		
		@RequestMapping("/loginstd")
		public String loginUser(@RequestParam String emailId, @RequestParam("password") String password) {
			
			if (homeService.loginUser(emailId, password)) {
				return "dashboard";
			} else {
				return "login";
			}
		}
			@RequestMapping("/addstudentPage")
			public String addStudentPage() {
				
					return "addstudent"; ///WEB-INF/jsp/addstudent.jsp
				}
			@RequestMapping("/addStudent")
	public void addStudent(@ModelAttribute Student student) {
		System.out.println(student);
		
		homeService.registerService(student);
	}
	}


