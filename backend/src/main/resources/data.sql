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
VALUES ('Καρδίτσα', '');

-- Κάθε νησί είναι ξεχωριστή περιοχή
INSERT INTO region (name, description) VALUES
    ('Ζάκυνθος', ''),
    ('Κέρκυρα', ''),
    ('Κεφαλονιά', ''),
    ('Κύθηρα', ''),
    ('Χίος', ''),
    ('Εύβοια', '');

INSERT INTO dance (name, rhythm)
VALUES ('Τσάμικο', '3/4');

INSERT INTO dance (name, rhythm)
VALUES ('Χασαποσέρβικο', '2/4');

INSERT INTO dance (name, rhythm)
VALUES ('Πεντοζάλης', '2/4');

INSERT INTO dance (name, rhythm)
VALUES ('Μαλεβιζιώτικο', '2/4');

INSERT INTO dance_region (dance_id, region_id)
VALUES (1, 2);

INSERT INTO dance_region (dance_id, region_id)
VALUES (1, 4);

INSERT INTO dance_region (dance_id, region_id)
VALUES (3, 1);

INSERT INTO dance_region (dance_id, region_id)
VALUES (4, 1);

-- Κρήτη: οι υπόλοιποι χοροί (ο Πεντοζάλης και το Μαλεβιζιώτικο μπήκαν πιο πάνω)
INSERT INTO dance (name) VALUES
    ('Τριζάλης'),
    ('Ανωγιανό'),
    ('Κισσαμίτικο'),
    ('Συρτό Χανιώτη'),
    ('Σιγανός'),
    ('Πρινιώτης ή Πρινιανός'),
    ('Ζερβόδεξος'),
    ('Ντουρνεράκια'),
    ('Εθιανός πηδηχτός'),
    ('Μικρό μικράκι'),
    ('Απανωμερίτης'),
    ('Γλυκομηλίτσα');

INSERT INTO dance (name, description) VALUES
    ('Λαζώτης', 'Γυναικείος χορός.'),
    ('Ρόδο', 'Γυναικείος χορός.');

-- Σύνδεση με την περιοχή μέσω ονόματος, για να μη μετράμε id
INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Κρήτη' AND d.name IN (
    'Τριζάλης',
    'Ανωγιανό',
    'Κισσαμίτικο',
    'Συρτό Χανιώτη',
    'Σιγανός',
    'Πρινιώτης ή Πρινιανός',
    'Ζερβόδεξος',
    'Ντουρνεράκια',
    'Εθιανός πηδηχτός',
    'Μικρό μικράκι',
    'Απανωμερίτης',
    'Γλυκομηλίτσα',
    'Λαζώτης',
    'Ρόδο');

-- Ανατολική Ρωμυλία (σε παρένθεση το χωριό, όταν ο ίδιος χορός υπάρχει σε πολλά)
INSERT INTO dance (name) VALUES
    ('Τσέστος'),
    ('Στις τρεις'),
    ('Ζέρβος'),
    ('Ζερβός'),
    ('Τροίρου'),
    ('Μπαϊντούσκα (Μοναστήρι)'),
    ('Μπαϊντούσκα (Μπογιαλίκι)'),
    ('Μπαϊντούσκα (Καβακλί)'),
    ('Μιλλίσω'),
    ('Μπογδάνος'),
    ('Συγκαθιστός');

INSERT INTO dance (name, description) VALUES
    ('Γιάρισκα', 'Από τα παράλια της Μαύρης Θάλασσας.'),
    ('Σφαρλής', 'Από τα παράλια της Μαύρης Θάλασσας.'),
    ('Τραμπανιστός', 'Από τα παράλια της Μαύρης Θάλασσας.'),
    ('Τρεμουλιαστός', 'Από τα παράλια της Μαύρης Θάλασσας.');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Ανατολική Ρωμυλία' AND d.name IN (
    'Τσέστος',
    'Στις τρεις',
    'Ζέρβος',
    'Ζερβός',
    'Τροίρου',
    'Μπαϊντούσκα (Μοναστήρι)',
    'Μπαϊντούσκα (Μπογιαλίκι)',
    'Μπαϊντούσκα (Καβακλί)',
    'Μιλλίσω',
    'Μπογδάνος',
    'Συγκαθιστός',
    'Γιάρισκα',
    'Σφαρλής',
    'Τραμπανιστός',
    'Τρεμουλιαστός');

-- Ήπειρος (το γενικό Τσάμικο μπήκε πιο πάνω)
INSERT INTO dance (name, description) VALUES
    ('Κλέφτες', NULL),
    ('Φεζοδερβέναγας', NULL),
    ('Καγκέλι', 'Από τη Ρούμελη.'),
    ('Φυσούνι', NULL),
    ('Πωγωνίσιος', NULL),
    ('Ζαγορίσιος', NULL),
    ('Μπεράτι', 'Μπεράτι Θεσσαλίας.'),
    ('Μπεράτι - τσακιστός - πωγωνίσιο', NULL),
    ('Μαρίκα', 'Γυναικείος χορός.'),
    ('Τσάμικο Κόνιτσας', 'Από την Κόνιτσα.'),
    ('Βασιλαρχόντισσα', 'Από το Μέτσοβο.'),
    ('Τσάμικο Μετσόβου', 'Από το Μέτσοβο.');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Ήπειρος' AND d.name IN (
    'Κλέφτες',
    'Φεζοδερβέναγας',
    'Καγκέλι',
    'Φυσούνι',
    'Πωγωνίσιος',
    'Ζαγορίσιος',
    'Μπεράτι',
    'Μπεράτι - τσακιστός - πωγωνίσιο',
    'Μαρίκα',
    'Τσάμικο Κόνιτσας',
    'Βασιλαρχόντισσα',
    'Τσάμικο Μετσόβου');

-- Μακεδονία
INSERT INTO dance (name, description) VALUES
    ('Κίνησαν τα καράβια & Λενιώ', 'Από την Άσσηρο.'),
    ('Συρτός Ασσήρου', 'Από την Άσσηρο.'),
    ('Τρεχάτος', NULL),
    ('Σαρακίνα', 'Γυναικείος χορός.'),
    ('Μάης Βλάστης', NULL),
    ('Μουλάεβο', NULL),
    ('Μπαϊντούσκα Λουτακίου', NULL),
    ('Τικφέσκινο', NULL),
    ('Μάρενα - Στάνκενα', NULL),
    ('Μπέλα Ολύμπια', NULL),
    ('Τρίτα Πάτα', NULL),
    ('Μπαϊντούσκινο', NULL),
    ('Συρτό Μακεδονίας', NULL),
    ('Σόφκα', 'Γυναικείος χορός.'),
    ('Πουσνίτσα', NULL),
    ('Λεβέντικο', NULL),
    ('Γκάιντα', NULL),
    ('Ζάικο', NULL),
    ('Ράικο', NULL),
    ('Απάνω στην τριανταφυλλιά', 'Από τη Χαλκιδική.'),
    ('Ένας κοντός κοντούτσικος', 'Από τη Χαλκιδική.'),
    ('Καγκελευτός', 'Από τη Χαλκιδική.'),
    ('Σήμερα είναι τ'' Αϊ-Λιά', 'Από τη Χαλκιδική.');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Μακεδονία' AND d.name IN (
    'Κίνησαν τα καράβια & Λενιώ',
    'Συρτός Ασσήρου',
    'Τρεχάτος',
    'Σαρακίνα',
    'Μάης Βλάστης',
    'Μουλάεβο',
    'Μπαϊντούσκα Λουτακίου',
    'Τικφέσκινο',
    'Μάρενα - Στάνκενα',
    'Μπέλα Ολύμπια',
    'Τρίτα Πάτα',
    'Μπαϊντούσκινο',
    'Συρτό Μακεδονίας',
    'Σόφκα',
    'Πουσνίτσα',
    'Λεβέντικο',
    'Γκάιντα',
    'Ζάικο',
    'Ράικο',
    'Απάνω στην τριανταφυλλιά',
    'Ένας κοντός κοντούτσικος',
    'Καγκελευτός',
    'Σήμερα είναι τ'' Αϊ-Λιά');

-- Πελοπόννησος (το γενικό Τσάμικο μπήκε πιο πάνω)
INSERT INTO dance (name) VALUES
    ('Τσακώνικος'),
    ('Καπετάν Ζαχαριάς'),
    ('Αρβανιτοβλάχικο'),
    ('Αραχωβίτικος'),
    ('Καλαματιανό');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Πελοπόννησος' AND d.name IN (
    'Τσακώνικος',
    'Καπετάν Ζαχαριάς',
    'Αρβανιτοβλάχικο',
    'Αραχωβίτικος',
    'Καλαματιανό');

-- Ζάκυνθος
INSERT INTO dance (name) VALUES
    ('Κυνηγός'),
    ('Λεβαντίνικος συρτός'),
    ('Γερανός ή μεγάλος Ζακυνθινός');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Ζάκυνθος' AND d.name IN (
    'Κυνηγός',
    'Λεβαντίνικος συρτός',
    'Γερανός ή μεγάλος Ζακυνθινός');

-- Κέρκυρα
INSERT INTO dance (name) VALUES
    ('Θοδωράκινα'),
    ('Γαζιανάκης'),
    ('Μπαλλέτες'),
    ('Φουρλάνα'),
    ('Κορακιανίτικος'),
    ('Ρούγα ή Κερκυραϊκός Συρτός'),
    ('Περαντζάδα'),
    ('Αϊ-Γιώργης');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Κέρκυρα' AND d.name IN (
    'Θοδωράκινα',
    'Γαζιανάκης',
    'Μπαλλέτες',
    'Φουρλάνα',
    'Κορακιανίτικος',
    'Ρούγα ή Κερκυραϊκός Συρτός',
    'Περαντζάδα',
    'Αϊ-Γιώργης');

-- Κεφαλονιά
INSERT INTO dance (name) VALUES
    ('Κουτσός'),
    ('Μπαρμπουνάκι'),
    ('Μπάλος'),
    ('Διβαράτικος'),
    ('Βλαχοπούλες'),
    ('Σταυρωτός Πυλάρου'),
    ('Μανέτας'),
    ('Μέρμηγκας');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Κεφαλονιά' AND d.name IN (
    'Κουτσός',
    'Μπαρμπουνάκι',
    'Μπάλος',
    'Διβαράτικος',
    'Βλαχοπούλες',
    'Σταυρωτός Πυλάρου',
    'Μανέτας',
    'Μέρμηγκας');

-- Κύθηρα
INSERT INTO dance (name) VALUES
    ('Μεσαρίτικος'),
    ('Κομπιανικος'),
    ('Τσιριγώτικος'),
    ('Ζαγαράκια');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Κύθηρα' AND d.name IN (
    'Μεσαρίτικος',
    'Κομπιανικος',
    'Τσιριγώτικος',
    'Ζαγαράκια');

-- Χίος
INSERT INTO dance (name) VALUES
    ('Πυργούσκος');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Χίος' AND d.name IN (
    'Πυργούσκος');

-- Εύβοια
INSERT INTO dance (name, rhythm, description) VALUES
    ('Σταυρούλα', NULL, 'Γυναικείος χορός από τη Νότια Εύβοια.'),
    ('Καβοντορίτικος', NULL, 'Από τη Νότια Εύβοια.'),
    ('Μπεράτικος Χειμαδιώτικος', NULL, 'Από τη Βόρεια Εύβοια.'),
    ('Κουμιοτοπούλες', '2/4', 'Από τη Νότια Εύβοια.');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Εύβοια' AND d.name IN (
    'Σταυρούλα',
    'Καβοντορίτικος',
    'Μπεράτικος Χειμαδιώτικος',
    'Κουμιοτοπούλες');

-- Καρδίτσα
INSERT INTO dance (name) VALUES
    ('Αγόρι μήλο'),
    ('Ζάβαλος'),
    ('Τάι-τάι'),
    ('Κλειστός Αργιθέας'),
    ('Σουζάνα');

INSERT INTO dance_region (dance_id, region_id)
SELECT d.id, r.id FROM dance d, region r
WHERE r.name = 'Καρδίτσα' AND d.name IN (
    'Αγόρι μήλο',
    'Ζάβαλος',
    'Τάι-τάι',
    'Κλειστός Αργιθέας',
    'Σουζάνα');

INSERT INTO song (title, file_name, dance_id)
VALUES ('Πεντοζάλι 1', 'pentozali-1.mp3', 3);
