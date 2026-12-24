-- 3 formateurs (ids 1 à 3)
INSERT INTO trainers (full_name, last_name, email) VALUES
('Karim',  'Bennani', 'karim.bennani@veillehub.ma'),
('Salma',  'Idrissi', 'salma.idrissi@veillehub.ma'),
('Youssef','Alaoui',  'youssef.alaoui@veillehub.ma');

-- 10 sujets (ids 1 à 10) ; les sujets 9 et 10 ne seront jamais présentés
INSERT INTO subjects (title, category, difficulty, description, creation_date, trainer_id) VALUES
('Flexbox et Grid',            'front',       1, 'Mise en page CSS moderne',              '2026-09-07', 1),
('DOM et événements',          'front',       2, 'Manipuler la page avec JavaScript',     '2026-09-14', 1),
('API REST',                   'back',        2, 'Principes et verbes HTTP',              '2026-09-21', 2),
('Authentification JWT',       'back',        3, 'Sécuriser une API avec des jetons',     '2026-10-05', 2),
('Jointures SQL',              'bdd',         2, 'INNER, LEFT et RIGHT JOIN',             '2026-10-12', 3),
('Normalisation',              'bdd',         3, 'Les trois premières formes normales',   DEFAULT,      3),
('Git et GitHub',              'outils',      1, 'Branches, commits et pull requests',    DEFAULT,      1),
('Prise de parole en public',  'soft_skills', 1, 'Structurer et animer un exposé',        DEFAULT,      2),
('Docker',                     'outils',      3, 'Conteneuriser une application',         DEFAULT,      3),
('Gestion du temps',           'soft_skills', 1, DEFAULT,                                 DEFAULT,      2);

-- 12 apprenants (ids 1 à 12) ; l'apprenant 12 n'aura aucune présentation
INSERT INTO learners (first_name, last_name, email, classe) VALUES
('Amine',   'Tazi',      'amine.tazi@example.com',      DEFAULT),
('Sara',    'El Fassi',  'sara.elfassi@example.com',    DEFAULT),
('Mehdi',   'Chraibi',   'mehdi.chraibi@example.com',   DEFAULT),
('Imane',   'Berrada',   'imane.berrada@example.com',   DEFAULT),
('Omar',    'Lahlou',    'omar.lahlou@example.com',     'A2'),
('Nada',    'Amrani',    'nada.amrani@example.com',     'A2'),
('Hamza',   'Ziani',     'hamza.ziani@example.com',     'A2'),
('Khadija', 'Naciri',    'khadija.naciri@example.com',  'A2'),
('Anas',    'Kettani',   'anas.kettani@example.com',    'B1'),
('Lina',    'Sebti',     'lina.sebti@example.com',      'B1'),
('Reda',    'Ouazzani',  'reda.ouazzani@example.com',   'B1'),
('Hiba',    'Mansouri',  'hiba.mansouri@example.com',   DEFAULT);

-- 15 présentations : 12 notées, 3 non notées (note NULL)
INSERT INTO presentations (learner_id, subject_id, presentation_date, note, feedback) VALUES
(1,  1, '2026-10-19', 15.50, 'Exposé clair et bien illustré'),
(2,  2, '2026-10-26', 17.00, 'Très bonne démonstration'),
(3,  3, '2026-11-02', 12.00, 'Exemples à approfondir'),
(4,  4, '2026-11-09', 14.25, 'Bonne maîtrise du sujet'),
(5,  5, '2026-11-16', 18.50, 'Excellent travail'),
(6,  6, '2026-11-23',  9.75, 'Revoir la troisième forme normale'),
(7,  7, '2026-11-30', 13.00, 'Correct, rythme un peu rapide'),
(8,  8, '2026-12-07', 16.00, 'Très à l''aise à l''oral'),
(9,  1, '2026-12-07', 11.50, 'Support à améliorer'),
(10, 2, '2026-12-14', 14.00, 'Bonne structure'),
(11, 3, '2026-12-14',  8.00, 'Notions de base à retravailler'),
(1,  4, '2026-12-21', 16.75, 'Nette progression'),
(2,  5, DEFAULT, NULL, DEFAULT),
(3,  6, DEFAULT, NULL, DEFAULT),
(4,  7, DEFAULT, NULL, DEFAULT);