# Horostrata

A web app for exploring traditional Greek dances. Pick a region, find its dances, and open a dance to read about it and listen to its songs.

The interface is in Greek. The database currently holds 106 dances and 13 regions.

![Home page with the search box, the list of regions and the dances of Crete](docs/home.png)

## Why I built it

I teach traditional Greek dances, and I wanted one place, both organised and good-looking, to keep the dances together with their music. In the future I would like to add videos, more information about the dances, and maybe even some kind of forum.

## Features

- **Browse by region:** one click on a region shows all its dances. A dance can belong to more than one region.
- **Search by name:** results update as you type, and accents and capital letters don't matter (`πεντοζαλης` finds `Πεντοζάλης`).
- **A page for each dance:** regions, rhythm, description, songs and a seminar video, where available.
- **Music player:** volume and playback speed from 50% to 150%, so you can practise a dance slowly.

![Page of the dance Pentozalis with its music player](docs/dance.png)

## Built with

- **Backend:** Java 27, Spring Boot 4, Spring Data JPA
- **Database:** H2, in memory
- **Frontend:** HTML, CSS and JavaScript, without a framework
- **Tests:** JUnit and MockMvc

## Run it locally

You need JDK 27. Maven is downloaded by the included wrapper.

```bash
git clone https://github.com/VasilisDimitrakopoulos/Horostrata.git
cd Horostrata/backend
```

On Windows (PowerShell):

```powershell
.\mvnw.cmd spring-boot:run
```

On Linux or macOS:

```bash
sh mvnw spring-boot:run
```

Then open http://localhost:8080.

To run the tests, use `test` instead of `spring-boot:run`.

### Music files

The recordings are not included in this repository, so without them the player shows a "file not found" message. To add your own, put the mp3 files in `backend/music/` and add a row for each one to the `song` table in [`data.sql`](backend/src/main/resources/data.sql).

## API

| Method | Path | Returns |
| --- | --- | --- |
| GET | `/api/regions` | All regions |
| GET | `/api/regions/{id}/dances` | The dances of a region |
| GET | `/api/dances` | All dances with their regions |
| GET | `/api/dances/{id}` | One dance, or 404 if it doesn't exist |
| GET | `/api/dances/{id}/songs` | The songs of a dance, or 404 if the dance doesn't exist |

## How it is organised

The backend code is split by feature (`region`, `dance`, `song`). Each request goes through the same layers:

```
Controller  →  Service  →  Repository  →  Database
```

- A dance and a region have a many-to-many relationship, because the same dance can be found in several regions.
- A song belongs to one dance. The database stores only its file name, and the audio stays on disk.
- The database is created from the entities and filled from `data.sql` every time the app starts.
- Search runs in the browser, because the home page has already loaded the full list of dances.

## Next steps

- Add more songs, rhythms, descriptions and videos
- Move from H2 to PostgreSQL, with Docker
- Publish the app online
- Add a map of Greece for choosing a region
- Explore the idea of a forum
