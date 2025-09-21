package crudCrudTest;

import com.intuit.karate.Runner;

public class CrudCrudTest {
    public static void main(String[] args) {
        Runner.path("src/test/java/crudCrudTest")
                .outputCucumberJson(true)
                .parallel(1);
    }
}