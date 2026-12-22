CREATE TABLE Performs(
  eng_id INT NOT NULL,
  task_id INT NOT NULL,
  hours_spent DECIMAL(5,2) NOT NULL CHECK(hours_spent > 0),

  PRIMARY KEY (eng_id,task_id),
  FOREIGN KEY (eng_id) REFERENCES Maintenance_Engineer(staff_id),
  FOREIGN KEY (task_id) REFERENCES Maintenance_Task(task_id)
);
