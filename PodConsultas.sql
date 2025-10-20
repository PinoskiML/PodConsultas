
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE podcasts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    host VARCHAR(50) NOT NULL,
    description TEXT,
    release_date DATE,
    category VARCHAR(50)
);

CREATE TABLE descargas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    podcast_id INT NOT NULL,
    download_timestamp DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    device_type VARCHAR(30),
    FOREIGN KEY (user_id) REFERENCES usuarios(id),
    FOREIGN KEY (podcast_id) REFERENCES podcasts(id)
);

CREATE TABLE detalles_descarga (
    descarga_id INT PRIMARY KEY,
    file_size FLOAT NOT NULL, -- in MB
    episode_duration INT, -- in minutes
    download_link VARCHAR(255) NOT NULL,
    file_format VARCHAR(10) NOT NULL,
    download_status VARCHAR(20) DEFAULT 'completado',
    FOREIGN KEY (descarga_id) REFERENCES descargas(id)
);

INSERT INTO usuarios (username, email, registration_date) VALUES
('MariaGarcia', 'maria.garcia@email.com', '2025-01-15 10:30:00'),
('CarlosLopez', 'carlos.lopez@email.com', '2025-02-20 14:45:00'),
('AnaRodriguez', 'ana.rodriguez@email.com', '2025-03-05 09:15:00'),
('JuanMartinez', 'juan.martinez@email.com', '2025-04-10 16:20:00'),
('LauraFernandez', 'laura.fernandez@email.com', '2025-05-12 11:10:00');

INSERT INTO podcasts (title, host, description, release_date, category) VALUES
('Historia de España', 'Miguel Sanchez', 'Un podcast sobre la historia de España desde sus inicios.', '2025-01-01', 'Historia'),
('Tecnología Hoy', 'Ana Vazquez', 'Las últimas novedades en tecnología y gadgets.', '2025-02-15', 'Tecnología'),
('Misterios Sin Resolver', 'Roberto Jimenez', 'Casos misteriosos que nunca fueron resueltos.', '2025-03-20', 'Misterio'),
('Cocina Fácil', 'Elena Morales', 'Recetas rápidas y sencillas para el día a día.', '2025-04-05', 'Cocina'),
('Fitness en Casa', 'David Torres', 'Ejercicios y rutinas para mantenerse en forma desde casa.', '2025-05-10', 'Bienestar');

INSERT INTO descargas (user_id, podcast_id, download_timestamp, device_type) VALUES
(1, 3, '2025-03-22 14:30:00', 'Smartphone'),
(1, 4, '2025-04-10 18:45:00', 'Tablet'),
(2, 1, '2025-01-05 10:15:00', 'Laptop'),
(2, 5, '2025-06-15 20:30:00', 'Smartphone'),
(3, 2, '2025-02-20 13:10:00', 'Desktop'),
(3, 3, '2025-03-25 09:45:00', 'Smartphone'),
(4, 4, '2025-04-12 16:20:00', 'Tablet'),
(4, 5, '2025-07-18 11:30:00', 'Smartphone'),
(5, 1, '2025-01-10 17:40:00', 'Laptop'),
(5, 2, '2025-02-25 12:15:00', 'Smartphone');

INSERT INTO detalles_descarga (descarga_id, file_size, episode_duration, download_link, file_format, download_status) VALUES
(1, 45.6, 32, 'https://podcasts.example.com/misterios/ep10.mp3', 'MP3', 'completado'),
(2, 78.2, 55, 'https://podcasts.example.com/cocina/ep5.mp3', 'MP3', 'completado'),
(3, 62.4, 42, 'https://podcasts.example.com/historia/ep1.mp3', 'MP3', 'completado'),
(4, 105.7, 75, 'https://podcasts.example.com/fitness/ep8.wav', 'WAV', 'completado'),
(5, 35.8, 25, 'https://podcasts.example.com/tecnologia/ep3.mp3', 'MP3', 'completado'),
(6, 42.3, 30, 'https://podcasts.example.com/misterios/ep12.mp3', 'MP3', 'fallido'),
(7, 92.1, 65, 'https://podcasts.example.com/cocina/ep8.mp3', 'MP3', 'completado'),
(8, 118.4, 85, 'https://podcasts.example.com/fitness/ep12.wav', 'WAV', 'pausado'),
(9, 58.7, 40, 'https://podcasts.example.com/historia/ep4.ogg', 'OGG', 'completado'),
(10, 32.5, 22, 'https://podcasts.example.com/tecnologia/ep7.mp3', 'MP3', 'completado');

SELECT 
    u.username AS "Usuario",
    p.title AS "Podcast",
    d.download_timestamp AS "Fecha Descarga",
    dd.file_size AS "Tamaño (MB)",
    dd.episode_duration AS "Duración (min)",
    dd.file_format AS "Formato",
    dd.download_status AS "Estado"
FROM 
    usuarios u
JOIN 
    descargas d ON u.id = d.user_id
JOIN 
    detalles_descarga dd ON d.id = dd.descarga_id
JOIN 
    podcasts p ON d.podcast_id = p.id
ORDER BY 
    u.username, d.download_timestamp;

SELECT 
    u.username AS "Usuario",
    p.title AS "Podcast",
    dd.download_status AS "Estado"
FROM 
    detalles_descarga dd
JOIN 
    descargas d ON dd.descarga_id = d.id
JOIN 
    usuarios u ON d.user_id = u.id
JOIN 
    podcasts p ON d.podcast_id = p.id
WHERE 
    dd.download_status IN ('fallido', 'pausado');