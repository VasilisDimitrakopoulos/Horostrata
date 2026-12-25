package gr.horostrata.backend.dance;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class DanceService {

    private final DanceRepository danceRepository;

    public DanceService(DanceRepository danceRepository) {
        this.danceRepository = danceRepository;
    }

    public List<Dance> getAllDances() {
        return danceRepository.findAll();
    }

    public Dance getDanceById(Long id) {
        return danceRepository.findById(id)
            .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND));
    }

    public List<Dance> getDancesByRegion(Long regionId) {
        return danceRepository.findByRegionsId(regionId);
    }
}