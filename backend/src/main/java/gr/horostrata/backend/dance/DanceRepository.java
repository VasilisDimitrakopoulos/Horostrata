package gr.horostrata.backend.dance;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

public interface DanceRepository extends JpaRepository<Dance, Long> {
    List<Dance> findByRegionsId(Long regionId);
}
