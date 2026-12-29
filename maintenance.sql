USE lab_loan;

CREATE TABLE maintenance (
  id INT AUTO_INCREMENT PRIMARY KEY,
  equipment_id INT NOT NULL,
  maintenance_date DATE NOT NULL,
  notes TEXT,
  cost DECIMAL(8,2) NOT NULL DEFAULT 0 CHECK (cost >= 0),
  FOREIGN KEY (equipment_id) REFERENCES equipment (id) ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO maintenance (equipment_id, maintenance_date, notes, cost) VALUES
  (7, '2026-12-15', 'Pembersihan lensa kamera', 80.00),
  (3, '2026-12-20', 'Tukar penyesuai kuasa penghala', 25.50);