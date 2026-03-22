package com.nt;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import com.nt.entity.Patients;
import com.nt.repositary.IUserRepositary;

@Component
public class AdminSeeder implements CommandLineRunner
{
	
	@Autowired
	private IUserRepositary userRepo;

	@Override
	public void run(String... args) throws Exception {
		
		Optional<Patients> opt = userRepo.findByUsernameAndPassword("admin","admin");
	
		
		if(opt.isEmpty())
		{

		Patients user = new Patients();
		user.setUsername("admin");
		user.setPassword("admin");
		userRepo.save(user);
		}
		
	}

}
