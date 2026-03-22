package com.nt.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

import com.nt.entity.Doctor;
import com.nt.entity.Patients;
import com.nt.repositary.IDoctorReposistary;
import com.nt.repositary.IUserRepositary;
import com.nt.vo.Appointment;
import com.nt.vo.DoctorVO;
import com.nt.vo.UserVo;

@Service
public class DoctorServiceImpl implements IDoctorService
{
	@Autowired
	private IDoctorReposistary repo;
	@Autowired
	private IUserRepositary userRepo;
	
	@Autowired
	private JavaMailSender mailSender;
	
	@Override
	public String addDoctor(DoctorVO vo) {
		Doctor doctor = new Doctor();
		BeanUtils.copyProperties(vo, doctor);
		doctor.setNetFee(vo.getFee()+(vo.getFee()*0.18));
		doctor.setCreatedBy(System.getProperty("user.name"));
		
		int id =  repo.save(doctor).getId();
		 
		 return "Doctor Info Added with id :: "+id;
	
	}
	
	
	@Override
	public List<Doctor> getAllDoctor() {
		// TODO Auto-generated method stub
		return repo.findAll();
	}
	
	
	@Override
	public DoctorVO findById(int id) {
		Optional<Doctor> opt = repo.findById(id);
		if(opt.isPresent())
		{
			Doctor dr = opt.get();
			DoctorVO vo = new DoctorVO();
			BeanUtils.copyProperties(dr, vo);
			
			return vo;
		}
		else
			return null;
		
	}
	
	@Override
	public String updateRecord(DoctorVO vo)
	{
		Optional<Doctor> opt = repo.findById(vo.getId());
		if(opt.isPresent())
		{
			Doctor doctor = opt.get();
			doctor.setUpdatedBy(System.getProperty("user.name"));
			
			BeanUtils.copyProperties(vo, doctor);
			doctor.setNetFee(vo.getFee()+(vo.getFee()*0.18));
			
			return repo.save(doctor).getId()+" id no. Doctor Info Updated";
		}
		else
			return "Doctor Record not found";
	}
	
	@Override
	public String deleteRecord(int id) {
		repo.deleteById(id);
		
		return "Doctor Info delete with id no "+id;
		
	}
	
	@Override
	public Boolean verifyAdmin(UserVo vo) {
		Optional<Patients> opt = userRepo.findByUsernameAndPassword(vo.getUsername(),vo.getPassword());
		
		if(opt.isEmpty())
		{
			return false;
		}
		else
		{
			return true;
		}
		
	}
	
	@Override
	public Doctor bookPage(int id) {
		return repo.findById(id).orElseThrow();
	}
	
	@Override
	public void sendMail(Appointment appointment)
	{
		SimpleMailMessage mail = new SimpleMailMessage();
		
		

		    String body = "Dear Patient,\n\n"
		            + "Your appointment has been successfully booked.\n\n"
		            + "Appointment Details:\n"
		            + "Doctor Name : " + appointment.getDoctorName()+ "\n"
		            + "Issue : " + appointment.getIssue() + "\n"
		            + "Appointment Date : " + appointment.getAppointmentDate() + "\n\n"
		            + "Please arrive 10 minutes before your scheduled time.\n\n"
		            + "Thank you for choosing our healthcare services.\n\n"
		            + "Best Regards,\n"
		            + "Hospital Management";

		
		
		mail.setTo(appointment.getEmail());
		mail.setSubject("Appointment has been booked with Dr."+appointment.getDoctorName());
		mail.setText(body);
		mail.setFrom("skillswaparena@gmail.com");
		
		mailSender.send(mail);
		
	}
}
