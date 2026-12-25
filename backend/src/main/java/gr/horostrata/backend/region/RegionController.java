package gr.horostrata.backend.region;

import java.util.List;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import gr.horostrata.backend.dance.Dance;
import gr.horostrata.backend.dance.DanceService;

@RestController
@RequestMapping("/api/regions")
public class RegionController {

    private final RegionService regionService;
    private final DanceService danceService;


    public RegionController(RegionService regionService, DanceService danceService) {
        this.regionService = regionService;
        this.danceService = danceService;
    }

    @GetMapping
    public List<Region> getRegions() {
        return regionService.getAllRegions();
    }

    @GetMapping("/{id}/dances")
    public List<Dance> getDancesOfRegion(@PathVariable Long id) {
        return danceService.getDancesByRegion(id);
    }
}