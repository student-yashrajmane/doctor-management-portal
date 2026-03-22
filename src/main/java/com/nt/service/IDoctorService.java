package com.nt.service;

import java.util.List;

import com.nt.entity.Doctor;
import com.nt.vo.Appointment;
import com.nt.vo.DoctorVO;
import com.nt.vo.UserVo;

public interface IDoctorService 
{
	public String addDoctor(DoctorVO doctorVo);
	public List<Doctor> getAllDoctor();
	public DoctorVO findById(int id);
	public String updateRecord(DoctorVO doctorVo);
	public String deleteRecord(int id);
	public Boolean verifyAdmin(UserVo vo);
	public Doctor bookPage(int id);
	public void sendMail(Appointment appointment);
}
