-- Script name: inserts.sql
-- Author:      Rene Antoun
-- Purpose:     Insert sample data to test the integrity of this database system

-- The database used to insert the data into.
USE GeneticEngineeringDB;

-- Department table inserts
INSERT INTO Department (department_id, location, research_objectives) VALUES (1, 'Building A', 'Objective 1'), (2, 'Building B', 'Objective 2'), (3, 'Building C', 'Objective 3');

-- Insert data into Technician table
INSERT INTO Technician (name, contact, specialization, hire_date, location)  
VALUES  
('Tech John', 'john@example.com', 'Machine Maintenance', '2019-02-01', 'Workshop A'),
('Tech Jane', 'jane@example.com', 'Electrical Repairs', '2018-06-15', 'Workshop B'),
('Tech Alice', 'alice@example.com', 'General Repairs', '2020-04-12', 'Workshop C');

-- Insert data into Equipment table
INSERT INTO Equipment 
(equipment_id, purchase_date, warranty_date, Department_Department_id, Technician_technician_id) 
VALUES 
(1, '2022-01-01', '2025-01-01', 1, 1),
(2, '2023-02-02', '2026-02-02', 2, 2),
(3, '2024-03-03', '2027-03-03', 3, 3);

-- Insert data into Maintenance Record table
INSERT INTO `Maintenance Record` (logged_date, resolution_date, Equipment_equipment_id, Technician_technician_id)  
VALUES  
('2021-03-12', '2021-03-15', 1, 1),
('2022-02-20', '2022-02-23', 2, 2),
('2020-11-11', '2020-11-14', 3, 3);

-- Inserting values into Specialization table with explicit IDs
INSERT INTO `Specialization` (specialization_id, specialization_name, specialization_description) 
VALUES  
(1, 'Specialization_Name1', 'Description1'),
(2, 'Specialization_Name2', 'Description2'),
(3, 'Specialization_Name3', 'Description3');

INSERT INTO `Role` (role_id, description, researcher_id, project_id, Project_Project_id)
VALUES  
(1, 'Description1', 1, 1, 1),
(2, 'Description2', 2, 2, 2),
(3, 'Description3', 3, 3, 3);

-- Inserting values into Resarcher table
-- Inserting values into Resarcher table
INSERT INTO `Resarcher` (user_id, User_UserId, specialization, department_id, Department_Department_id, Specialization_specialization_id, Role_role_id) 
VALUES  
(1, 1, 'Spec1', 1, 1, 1, 1),
(2, 2, 'Spec2', 2, 2, 2, 2),
(3, 3, 'Spec3', 3, 3, 3, 3);



-- User table inserts
INSERT INTO `User` (UserId, Name, dob, Resarcher_researcher_id, Resarcher_User_UserId, Resarcher_Department_Department_id) 
VALUES  
(1, 'Alice', '1990-01-01', 1, 1, 1),  -- Assuming department_id is 1 for Alice
(2, 'Bob', '1992-02-02', 2, 2, 2),    -- Assuming department_id is 2 for Bob
(3, 'Trudi', '1994-03-03', 3, 3, 3);  -- Assuming department_id is 3 for Trudi

-- Inserting sample values into Literature table
INSERT INTO `Literature` (literature_id, title, authors, publication, journal, DOI, abstract) 
VALUES  
(1, 'Title1', 'Author A; Author B', '2022-01-01', 'Journal A', 'DOI-12345678', 'This is an abstract for Title1.'),  
(2, 'Title2', 'Author C; Author D', '2023-02-02', 'Journal B', 'DOI-87654321', 'This is an abstract for Title2.'),  
(3, 'Title3', 'Author E; Author F', '2024-03-03', 'Journal C', 'DOI-11223344', 'This is an abstract for Title3.');

-- Now, inserting values into Project table
INSERT INTO `Project` (project_id, start_date, end_date, Literature_literature_id) 
VALUES  
(1, '2022-01-01', '2022-12-31', 1), 
(2, '2023-01-01', '2023-12-31', 2), 
(3, '2024-01-01', '2024-12-31', 3);

-- Metadata table inserts
INSERT INTO Metadata (metadata_id, metadata_type, metadata_value) VALUES (1, 'Type1', 'Value1'), (2, 'Type2', 'Value2'), (3, 'Type3', 'Value3');


-- Dataset table inserts
INSERT INTO `Dataset` (dataset_id, status, creation_date, Project_Project_id, Metadata_metadata_id) 
VALUES  
(1, 'Active', '2022-01-01', 1, 1), 
(2, 'Inactive', '2023-01-01', 2, 2), 
(3, 'Pending', '2024-01-01', 3, 3);

-- Genetic Sequence Inserts
INSERT INTO `Genetic Sequence` 
(sequence_id, sequence_code, verified_status, Dataset_dataset_id, Dataset_Project_Project_id, Resarcher_researcher_id, Resarcher_User_UserId, Resarcher_Department_Department_id, Dataset_dataset_id1, Metadata_metadata_id)
VALUES 
(1, 'ATCG', TRUE, 1, 1, 1, 1, 1, 1, 1),
(2, 'CGTA', FALSE, 2, 2, 2, 2, 2, 2, 2),
(3, 'GATC', TRUE, 3, 3, 3, 3, 3, 3, 3);

-- Equipment inserts
INSERT INTO Equipment  (equipment_id, purchase_date, warranty_date, Department_Department_id, Technician_technician_id)  
VALUES  
(4, '2022-01-01', '2025-01-01', 1, 1), 
(5, '2023-02-02', '2026-02-02', 2, 2), 
(6, '2024-03-03', '2027-03-03', 3, 3);


-- Annotation table inserts
INSERT INTO Annotation  
(annotation_id, 
category_label, 
public_status, 
Resarcher_researcher_id, 
Resarcher_User_UserId, 
Resarcher_Department_Department_id, 
`Genetic Sequence_sequence_id`, 
`Genetic Sequence_Dataset_dataset_id`, 
`Genetic Sequence_Dataset_Project_Project_id`)  

VALUES  
(1, 'Label1', TRUE, 1, 1, 1, 1, 1, 1),  
(2, 'Label2', FALSE, 2, 2, 2, 2, 2, 2),  
(3, 'Label3', TRUE, 3, 3, 3, 3, 3, 3);



-- Variant table inserts
INSERT INTO Variant 
(variant_id, confidence_score, type, `Genetic Sequence_sequence_id`, `Genetic Sequence_Dataset_dataset_id`, `Genetic Sequence_Dataset_Project_Project_id`) 
VALUES 
(1, 95.5, 'Type1', 1, 1, 1), 
(2, 90.0, 'Type2', 2, 2, 2), 
(3, 85.5, 'Type3', 3, 3, 3);

-- Maintenance Record table inserts
INSERT INTO `Maintenance Record` 
(record_id, logged_date, resolution_date, Equipment_equipment_id, Technician_technician_id) 
VALUES 
(4, '2022-01-01', '2022-01-02', 1, 1), 
(5, '2023-02-02', '2023-02-03', 2, 2), 
(6, '2024-03-03', '2024-03-04', 3, 3);

-- Specialization table inserts
INSERT INTO Specialization 
(specialization_id, specialization_name, specialization_description) 
VALUES 
(4, 'Spec1', 'Description1'), 
(5, 'Spec2', 'Description2'), 
(6, 'Spec3', 'Description3');

-- Protein Expression table inserts
INSERT INTO `Protein expression` (expression_id, expression_type, expression_value, `Genetic Sequence_sequence_id`, `Genetic Sequence_Dataset_dataset_id`, `Genetic Sequence_Dataset_Project_Project_id`)
VALUES
    (1, 'Type1', 1.23, 12345, 54321, 9876),   
    (2, 'Type2', 4.56, 67890, 09876, 5432),   
    (3, 'Type3', 7.89, 98765, 56789, 1234);  


-- Research Phase table inserts
INSERT INTO `Research Phase` (phase_id, phase_name, phase_description, `Protein expression_expression_id`, `Protein expression_Genetic Sequence_sequence_id`, `Protein expression_Genetic Sequence_Dataset_dataset_id`, `Protein expression_Genetic Sequence_Dataset_Project_Project_id`, `Composite Dataset_composite_id`)
VALUES
    (1, 'Phase1', 'Description1', 1, 1, 1, 1, 1),   
    (2, 'Phase2', 'Description2', 1, 1, 1, 1, 2),   
    (3, 'Phase3', 'Description3', 1, 1, 1, 1, 3);  


-- Budget table inserts
INSERT INTO Budget (budget_id, amount, allocation_date, Project_Project_id)
VALUES
    (1, 1000.00, '2022-01-01', 1),   -- Replace with actual values
    (2, 2000.00, '2023-02-02', 2),   -- Replace with actual values
    (3, 3000.00, '2024-03-03', 3);  -- Replace with actual values


-- Composite Dataset table inserts
INSERT INTO `Composite Dataset` (composite_id, composite_name, composite_description) VALUES (1, 'Name1', 'Description1'), (2, 'Name2', 'Description2'), (3, 'Name3', 'Description3');


-- Subproject table inserts
INSERT INTO Subproject (subproject_id, subproject_name, subproject_description, Project_Project_id)
VALUES
    (1, 'Name1', 'Description1', 1),   
    (2, 'Name2', 'Description2', 2),   
    (3, 'Name3', 'Description3', 3);  


-- Role table inserts
INSERT INTO Role (researcher_id, description, project_id, Project_Project_id)
VALUES
    (1, 'Description1', 1, 1),  
    (2, 'Description2', 2, 2),   
    (3, 'Description3', 3, 3);  

