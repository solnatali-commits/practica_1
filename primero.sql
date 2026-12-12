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

INSERT INTO catalogo_libros (isbn, titulo, paginas, stock, formato) 
VALUES
        ('978-3-16-148410-0', 'El Gran Gatsby', 180, 5, 'fisico'),
        ('978-0-14-044913-6', 'Cien Años de Soledad', 417, 3, 'digital'),
        ('978-0-452-28423-4', '1984', 328, 10, 'fisico'),
        ('978-0-7432-7356-5', 'El Código Da Vinci', 489, 2, 'digital'),
        ('978-1-56619-909-4', 'Matar a un Ruiseñor', 281, 7, 'fisico');

SELECT * FROM catalogo_libros;#elegir run selected query o ctrl+ e 2 veces

UPDATE catalogo_libros
SET stock = 15, paginas = 10
WHERE id_libro = 18;

UPDATE catalogo_libros
SET stock = stock - 3
WHERE id_libro = 21;

SELECT * FROM catalogo_libros;

SELECT titulo, stock, formato
FROM catalogo_libros
ORDER BY stock DESC
LIMIT 2;

DELETE FROM catalogo_libros
WHERE id_libro = 18;

SELECT * FROM catalogo_libros;


