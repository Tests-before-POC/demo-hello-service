package demo.hello;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {
    /** The commit lets the smoke test prove which build is running. */
    public record Hello(String message, String environment, String commit) {}

    private final String environment;
    private final String commit;

    public HelloController(@Value("${app.environment}") String environment,
                           @Value("${app.commit}") String commit) {
        this.environment = environment;
        this.commit = commit;
    }

    @GetMapping("/hello")
    public Hello hello() {
        return new Hello("Hello World", environment, commit);
    }
}
