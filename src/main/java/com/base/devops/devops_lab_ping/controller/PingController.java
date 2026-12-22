package com.base.devops.devops_lab_ping.controller;

import com.base.devops.devops_lab_ping.dto.PingResponse;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1")
public class PingController {

	@PostMapping("/ping")
	public PingResponse ping() {
		return new PingResponse("pong");
	}
}
