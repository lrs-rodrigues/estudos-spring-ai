package com.study.lesson;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * Entry point for this lesson.
 *
 * LESSON: {lesson-name}
 * CONCEPT: {concept being studied}
 * PROVIDER: {active provider}
 *
 * How to run:
 *   mvn spring-boot:run
 *
 * Make sure to set your provider API key as an environment variable
 * before running. See application.properties for details.
 */
@SpringBootApplication
public class LessonApplication {

    public static void main(String[] args) {
        SpringApplication.run(LessonApplication.class, args);
    }

}
