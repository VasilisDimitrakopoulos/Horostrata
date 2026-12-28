INSERT INTO region (name, description) 
VALUES ('Κρήτη', 'Νησί με γρήγορους, πηδηχτούς χορούς και συνοδεία λύρας και λαούτου.');

INSERT INTO region (name, description) 
VALUES ('Ήπειρος', 'Ορεινή περιοχή με αργούς, βαριούς χορούς και πρωταγωνιστή το κλαρίνο.');

INSERT INTO region (name, description) 
VALUES ('Πόντος', '');

INSERT INTO region (name, description) 
VALUES ('Πελοπόννησος', '');

INSERT INTO region (name, description) 
VALUES ('Ανατολική Ρωμυλία', '');

INSERT INTO region (name, description) 
VALUES ('Μακεδονία', '');

INSERT INTO region (name, description) 
VALUES ('Επτάνησα', '');

INSERT INTO region (name, description) 
VALUES ('Κυκλάδες', '');

INSERT INTO dance (name, rhythm)
VALUES ('Τσάμικο', '3/4');

INSERT INTO dance (name, rhythm)
VALUES ('Χασαποσέρβικο', '2/4');

INSERT INTO dance (name, rhythm)
VALUES ('Πεντοζάλι', '2/4');

INSERT INTO dance (name, rhythm)
VALUES ('Μαλεβιζιώτης', '2/4');

INSERT INTO dance_region (dance_id, region_id)
VALUES (1, 2);

INSERT INTO dance_region (dance_id, region_id)
VALUES (1, 4);

INSERT INTO dance_region (dance_id, region_id)
VALUES (3, 1);

INSERT INTO dance_region (dance_id, region_id)
VALUES (4, 1);

INSERT INTO song (title, file_name, dance_id)
VALUES ('Πεντοζάλι 1', 'pentozali-1.mp3', 3);
