package gr.horostrata.backend.dance;

import java.util.List;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import gr.horostrata.backend.song.Song;
import gr.horostrata.backend.song.SongService;

@RestController
@RequestMapping("/api/dances")
public class DanceController {

    private final DanceService danceService;
    private final SongService songService;

    public DanceController(DanceService danceService, SongService songService) {
        this.danceService = danceService;
        this.songService = songService;
    }

    @GetMapping
    public List<Dance> getDances() {
        return danceService.getAllDances();
    }

    @GetMapping("/{id}")
    public Dance getDance(@PathVariable Long id) {
    return danceService.getDanceById(id);
}

    @GetMapping("/{id}/songs")
    public List<Song> getSongsOfDance(@PathVariable Long id) {
        return songService.getSongsByDance(id);
    }
}
