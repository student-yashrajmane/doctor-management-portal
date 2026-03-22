package com.nt.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.nt.entity.Doctor;
import com.nt.service.IDoctorService;
import com.nt.vo.Appointment;
import com.nt.vo.DoctorVO;
import com.nt.vo.UserVo;

@Controller
public class ShowController 
{
	
	@Autowired
	private IDoctorService service;
	
	@GetMapping("/")
	public String loadHome(Model model)
	{
	    model.addAttribute("staffdetails", new UserVo());
	    return "Home";
	}
	
	@GetMapping("/report")
	public String registerForm(Map<String,Object> map)
	{
		List<Doctor> list = service.getAllDoctor();
		map.put("doc", list);
		return "show_report";
	}
	
	@GetMapping("/add")
	public String showRegisterForm(@ModelAttribute("doctor") DoctorVO doctorVo)
	{
		
		return "show_register_form";
	}
	
	@PostMapping("/add")
	public String AddDataToDb(@ModelAttribute("doctor") DoctorVO doctorVo, RedirectAttributes attr)
	{
		String msg = service.addDoctor(doctorVo);
		attr.addFlashAttribute("addMsg",msg);
		
		return "redirect:report";
	}
	
	@GetMapping("/edit")
	public String editRecord(@RequestParam("id") int id,Map<String,Object> map)
	{
		DoctorVO vo = service.findById(id);
		map.put("editdoctor",vo);
		return "show_edit_form";
	}
	
	@PostMapping("/edit")
	public String updateRecordSave(@ModelAttribute("editdoctor") DoctorVO vo,RedirectAttributes attr)
	{
		String msg = service.updateRecord(vo);
		attr.addFlashAttribute("updateMsg",msg);
		return "redirect:report";
	}
	
	
	@GetMapping("/delete")
	public String deleteRecord(@RequestParam("id") int id,Map<String,Object> map)
	{
		map.put("msg", id);
		return "show_confirm_msg";
	}
	
	@GetMapping("/confirm")
	public String confirmDelete(@RequestParam("id") int id,RedirectAttributes attr)
	{
		String msg = service.deleteRecord(id);
		attr.addFlashAttribute("deleteMsg",msg);
		return "redirect:report";
	}
	
	@PostMapping("/staffLogin")
	public String staffLogin(@ModelAttribute("staffdetails")UserVo vo)
	{
		Boolean isAdmin = service.verifyAdmin(vo);
		if(isAdmin)
		{
			return "welcome";
		}else
		{
			return "Home";
		}
	}
	
	@GetMapping("/bookAppointment")
	public String bookAppointment(Map<String,Object> map)
	{
		List<Doctor> list = service.getAllDoctor();
		map.put("doc", list);
		
		return "show_doctor";
	}
	
	@GetMapping("/book")
	public String bookDetailsPage(@RequestParam("id")int id,Map<String,Object> map)
	{
		Doctor doc = service.bookPage(id);
		map.put("name", doc.getName());
		
		return "book_details";
		
	}
	
	
	@PostMapping("/confirmBooking")
	public String handleAppointment(
	        @RequestParam("doctorName") String doctorName,
	        @RequestParam("patientName") String patientName,
	        @RequestParam("email") String email,
	        @RequestParam("phone") String phone,
	        @RequestParam("appointmentDate") String date,
	        @RequestParam("issue") String issue,
	        Map<String, Object> map) {
		
		
		Appointment appointment = new Appointment();
		appointment.setDoctorName(doctorName);
		appointment.setAppointmentDate(date);
		appointment.setEmail(email);
		appointment.setIssue(issue);
		appointment.setPatientName(patientName);
		appointment.setPhone(phone);
		
		service.sendMail(appointment);
	    // 1. Log or Process data (You can call your service here)
	    System.out.println("Booking Received for Dr. " + doctorName);
	    System.out.println("Patient: " + patientName + " | Date: " + date);

	    // 2. Pass the data to the success page
	    map.put("pName", patientName);
	    map.put("dName", doctorName);
	    map.put("appDate", date);
	    map.put("msg", "Your appointment has been successfully scheduled!");

	    // 3. Return the name of your success JSP
	    return "booking_success"; 
	}
	
	

}
