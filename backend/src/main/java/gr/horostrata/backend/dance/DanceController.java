package gr.horostrata.backend.dance;

import java.util.List;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/dances")
public class DanceController {

    private final DanceService danceService;

    public DanceController(DanceService danceService) {
        this.danceService = danceService;
    }

    @GetMapping
    public List<Dance> getDances() {
        return danceService.getAllDances();
    }

    @GetMapping("/{id}")
    public Dance getDance(@PathVariable Long id) {
    return danceService.getDanceById(id);
}
}