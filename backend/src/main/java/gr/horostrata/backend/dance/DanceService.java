package gr.horostrata.backend.dance;

import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class DanceService {

    private final DanceRepository danceRepository;

    public DanceService(DanceRepository danceRepository) {
        this.danceRepository = danceRepository;
    }

    public List<Dance> getAllDances() {
        return danceRepository.findAll();
    }
}