package gr.horostrata.backend.dance;

import static org.hamcrest.Matchers.containsInAnyOrder;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.test.web.servlet.MockMvc;

@SpringBootTest
@AutoConfigureMockMvc
class DanceControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    void returnsAllDances() throws Exception {
        mockMvc.perform(get("/api/dances"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].name").value("Τσάμικο"))
                .andExpect(jsonPath("$[0].rhythm").value("3/4"));
    }

    @Test
    void returnsRegionsOfDance() throws Exception {
        mockMvc.perform(get("/api/dances/1"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.regions[*].name", containsInAnyOrder("Ήπειρος", "Πελοπόννησος")));
    }

    @Test
    void returnsNotFoundForUnknownDance() throws Exception {
        mockMvc.perform(get("/api/dances/9999"))
                .andExpect(status().isNotFound());
    }

    @Test
    void returnsSongsOfDance() throws Exception {
        mockMvc.perform(get("/api/dances/3/songs"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].fileName").value("pentozali-1.mp3"));
    }

    @Test
    void returnsEmptyListForDanceWithoutSongs() throws Exception {
        mockMvc.perform(get("/api/dances/2/songs"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$").isEmpty());
    }

    @Test
    void returnsNotFoundForSongsOfUnknownDance() throws Exception {
        mockMvc.perform(get("/api/dances/9999/songs"))
                .andExpect(status().isNotFound());
    }
}
