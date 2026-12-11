CREATE DATABASE IF NOT EXISTS libros;
USE libros;

CREATE TABLE IF NOT EXISTS catalogo_libros(
    id_libro INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(13) UNIQUE NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    paginas INT CHECK (paginas > 0),
    stock INT DEFAULT 1 CHECK (stock >= 0),
    formato VARCHAR(15) NOT NULL CHECK (formato IN ('fisico', 'digital'))
);
