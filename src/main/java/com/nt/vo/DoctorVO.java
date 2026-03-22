package com.nt.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
public class DoctorVO
{
	private Integer id;
	@NonNull
	private String name;
	@NonNull
	private String addrs;
	@NonNull
	private String specialization;
	@NonNull
	private Double fee;
	private Double netFee;
	

}
