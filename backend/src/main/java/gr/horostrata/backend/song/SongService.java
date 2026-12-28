package gr.horostrata.backend.song;

import java.util.List;

import org.springframework.stereotype.Service;

import gr.horostrata.backend.dance.DanceService;

@Service
public class SongService {

    private final SongRepository songRepository;
    private final DanceService danceService;

    public SongService(SongRepository songRepository, DanceService danceService) {
        this.songRepository = songRepository;
        this.danceService = danceService;
    }

    public List<Song> getSongsByDance(Long danceId) {
        danceService.getDanceById(danceId); // βγάζει 404 αν ο χορός δεν υπάρχει
        return songRepository.findByDanceIdOrderById(danceId);
    }
}
