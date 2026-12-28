package gr.horostrata.backend.song;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

public interface SongRepository extends JpaRepository<Song, Long> {
    List<Song> findByDanceIdOrderById(Long danceId);
}
