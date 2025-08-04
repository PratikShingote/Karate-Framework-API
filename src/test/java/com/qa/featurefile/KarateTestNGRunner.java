package com.qa.featurefile;

import org.testng.annotations.Test;

import com.intuit.karate.Runner;

public class KarateTestNGRunner {
	
	@Test
    public void runKarateTests() {
        Runner.path("classpath:com/qa/featurefile")
              .parallel(1);     // Set to >1 for parallel execution
//        	  .tags("~@ignore") // Optional: run everything except @ignore
            
    }

}
