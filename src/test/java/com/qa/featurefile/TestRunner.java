package com.qa.featurefile;

import com.intuit.karate.junit5.Karate;

public class TestRunner {
	
	//@Karate.Test
	Karate getMethodForReqres(){
		return Karate.run("GetReqres").relativeTo(getClass());
	}
	
	@Karate.Test
	Karate postMethodForReqres(){
		return Karate.run("PostReqres").relativeTo(getClass());
	}

}
