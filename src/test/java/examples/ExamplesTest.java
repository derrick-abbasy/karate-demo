// package examples;

// import com.intuit.karate.junit5.Karate;
// import com.intuit.karate.Runner;
// import com.intuit.karate.Results;
// import org.junit.jupiter.api.Test;
// import static org.junit.jupiter.api.Assertions.assertTrue;

// class ExamplesTest {

//     @Karate.Test
//     Karate testAll() {
//         return Karate.run("classpath:examples").relativeTo(getClass());
//     }

//     @Test
//     void testParallel() {
//         Results results = Runner.path("classpath:examples")
//                 .outputHtmlReport(true)
//                 .parallel(5);
//         assertTrue(results.getFailCount() == 0, results.getErrorMessages());
//     }
// }

package examples;

import com.intuit.karate.Runner;
import com.intuit.karate.Results;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertTrue;

class ExamplesTest {

    @Test
    void testParallel() {
        Results results = Runner.path("classpath:examples")
                .outputHtmlReport(true)
                .parallel(5);
        assertTrue(results.getFailCount() == 0, results.getErrorMessages());
    }
}