-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema GeneticEngineeringDB
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `GeneticEngineeringDB` ;

-- -----------------------------------------------------
-- Schema GeneticEngineeringDB
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `GeneticEngineeringDB` DEFAULT CHARACTER SET utf8 ;
USE `GeneticEngineeringDB` ;

-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Department`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Department` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Department` (
  `Department_id` INT NOT NULL AUTO_INCREMENT,
  `location` VARCHAR(255) NOT NULL,
  `research_objectives` MEDIUMTEXT NOT NULL,
  PRIMARY KEY (`Department_id`),
  UNIQUE INDEX `Department_id_UNIQUE` (`Department_id` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Specialization`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Specialization` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Specialization` (
  `specialization_id` INT NOT NULL AUTO_INCREMENT,
  `specialization_name` VARCHAR(255) NOT NULL,
  `specialization_description` MEDIUMTEXT NOT NULL,
  PRIMARY KEY (`specialization_id`),
  UNIQUE INDEX `specialization_id_UNIQUE` (`specialization_id` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Literature`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Literature` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Literature` (
  `literature_id` INT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL,
  `authors` MEDIUMTEXT NOT NULL,
  `publication` DATE NOT NULL,
  `journal` VARCHAR(255) NOT NULL,
  `DOI` VARCHAR(255) NULL,
  `abstract` MEDIUMTEXT NOT NULL,
  PRIMARY KEY (`literature_id`),
  UNIQUE INDEX `literature_id_UNIQUE` (`literature_id` ASC) VISIBLE,
  UNIQUE INDEX `DOI_UNIQUE` (`DOI` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Project`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Project` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Project` (
  `Project_id` INT NOT NULL AUTO_INCREMENT,
  `start_date` DATE NOT NULL,
  `end_date` DATE NOT NULL,
  `Literature_literature_id` INT NOT NULL,
  PRIMARY KEY (`Project_id`),
  UNIQUE INDEX `Project_id_UNIQUE` (`Project_id` ASC) VISIBLE,
  INDEX `fk_Project_Literature1_idx` (`Literature_literature_id` ASC) VISIBLE,
  CONSTRAINT `fk_Project_Literature1`
    FOREIGN KEY (`Literature_literature_id`)
    REFERENCES `GeneticEngineeringDB`.`Literature` (`literature_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Role`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Role` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Role` (
  `role_id` INT NOT NULL AUTO_INCREMENT,
  `description` VARCHAR(255) NOT NULL,
  `researcher_id` INT NOT NULL,
  `project_id` INT NOT NULL,
  `Project_Project_id` INT NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE INDEX `role_id_UNIQUE` (`role_id` ASC) VISIBLE,
  INDEX `fk_Role_Project1_idx` (`Project_Project_id` ASC) VISIBLE,
  CONSTRAINT `fk_Role_Project1`
    FOREIGN KEY (`Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Project` (`Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Resarcher`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Resarcher` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Resarcher` (
  `researcher_id` INT NOT NULL AUTO_INCREMENT,
  `specialization` VARCHAR(255) NOT NULL,
  `department_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `User_UserId` INT NOT NULL,
  `Department_Department_id` INT NOT NULL,
  `Specialization_specialization_id` INT NOT NULL,
  `Role_role_id` INT NOT NULL,
  UNIQUE INDEX `user_id_UNIQUE` (`researcher_id` ASC) VISIBLE,
  PRIMARY KEY (`researcher_id`, `User_UserId`, `Department_Department_id`, `Role_role_id`),
  INDEX `fk_Resarcher_Specialization1_idx` (`Specialization_specialization_id` ASC) VISIBLE,
  INDEX `fk_Resarcher_Role1_idx` (`Role_role_id` ASC) VISIBLE,
  CONSTRAINT `fk_Resarcher_Specialization1`
    FOREIGN KEY (`Specialization_specialization_id`)
    REFERENCES `GeneticEngineeringDB`.`Specialization` (`specialization_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Resarcher_Role1`
    FOREIGN KEY (`Role_role_id`)
    REFERENCES `GeneticEngineeringDB`.`Role` (`role_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;



-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`User`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`User` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`User` (
  `UserId` INT NOT NULL AUTO_INCREMENT,
  `Name` VARCHAR(255) NOT NULL COMMENT 'A',
  `dob` DATE NOT NULL,
  `Resarcher_researcher_id` INT NOT NULL,
  `Resarcher_User_UserId` INT NOT NULL,
  `Resarcher_Department_Department_id` INT NOT NULL,
  PRIMARY KEY (`UserId`, `Resarcher_researcher_id`, `Resarcher_User_UserId`, `Resarcher_Department_Department_id`),
  UNIQUE INDEX `UserId_UNIQUE` (`UserId` ASC) VISIBLE,
  INDEX `fk_User_Resarcher_idx` (`Resarcher_researcher_id` ASC, `Resarcher_User_UserId` ASC, `Resarcher_Department_Department_id` ASC) VISIBLE,
  CONSTRAINT `fk_User_Resarcher`
    FOREIGN KEY (`Resarcher_researcher_id` , `Resarcher_User_UserId` , `Resarcher_Department_Department_id`)
    REFERENCES `GeneticEngineeringDB`.`Resarcher` (`researcher_id` , `User_UserId` , `Department_Department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Metadata`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Metadata` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Metadata` (
  `metadata_id` INT NOT NULL AUTO_INCREMENT,
  `metadata_type` VARCHAR(255) NOT NULL,
  `metadata_value` MEDIUMTEXT NOT NULL,
  PRIMARY KEY (`metadata_id`),
  UNIQUE INDEX `metadata_id_UNIQUE` (`metadata_id` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Dataset`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Dataset` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Dataset` (
  `dataset_id` INT NOT NULL AUTO_INCREMENT,
  `status` VARCHAR(255) NOT NULL,
  `creation_date` DATE NOT NULL,
  `Project_Project_id` INT NOT NULL,
  `Metadata_metadata_id` INT NOT NULL,
  PRIMARY KEY (`dataset_id`),
  UNIQUE INDEX `dataset_id_UNIQUE` (`dataset_id` ASC) VISIBLE,
  INDEX `fk_Dataset_Project1_idx` (`Project_Project_id` ASC) VISIBLE,
  INDEX `fk_Dataset_Metadata1_idx` (`Metadata_metadata_id` ASC) VISIBLE,
  CONSTRAINT `fk_Dataset_Project1`
    FOREIGN KEY (`Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Project` (`Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Dataset_Metadata1`
    FOREIGN KEY (`Metadata_metadata_id`)
    REFERENCES `GeneticEngineeringDB`.`Metadata` (`metadata_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Genetic Sequence`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Genetic Sequence` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Genetic Sequence` (
  `sequence_id` INT NOT NULL AUTO_INCREMENT,
  `sequence_code` VARCHAR(255) NOT NULL,
  `verified_status` TINYINT(1) NOT NULL,
  `Dataset_dataset_id` INT NOT NULL,
  `Dataset_Project_Project_id` INT NOT NULL,
  `Resarcher_researcher_id` INT NOT NULL,
  `Resarcher_User_UserId` INT NOT NULL,
  `Resarcher_Department_Department_id` INT NOT NULL,
  `Dataset_dataset_id1` INT NOT NULL,
  `Metadata_metadata_id` INT NOT NULL,
  PRIMARY KEY (`sequence_id`, `Dataset_dataset_id`, `Dataset_Project_Project_id`),
  UNIQUE INDEX `sequence_id_UNIQUE` (`sequence_id` ASC) VISIBLE,
  INDEX `fk_Genetic Sequence_Resarcher1_idx` (`Resarcher_researcher_id` ASC, `Resarcher_User_UserId` ASC, `Resarcher_Department_Department_id` ASC) VISIBLE,
  INDEX `fk_Genetic Sequence_Dataset1_idx` (`Dataset_dataset_id1` ASC) VISIBLE,
  INDEX `fk_Genetic Sequence_Metadata1_idx` (`Metadata_metadata_id` ASC) VISIBLE,
  CONSTRAINT `fk_Genetic Sequence_Resarcher1`
    FOREIGN KEY (`Resarcher_researcher_id` , `Resarcher_User_UserId` , `Resarcher_Department_Department_id`)
    REFERENCES `GeneticEngineeringDB`.`Resarcher` (`researcher_id` , `User_UserId` , `Department_Department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Genetic Sequence_Dataset1`
    FOREIGN KEY (`Dataset_dataset_id1`)
    REFERENCES `GeneticEngineeringDB`.`Dataset` (`dataset_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Genetic Sequence_Metadata1`
    FOREIGN KEY (`Metadata_metadata_id`)
    REFERENCES `GeneticEngineeringDB`.`Metadata` (`metadata_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Technician`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Technician` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Technician` (
  `technician_id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `contact` VARCHAR(255) NOT NULL,
  `specialization` VARCHAR(255) NOT NULL,
  `hire_date` DATE NOT NULL,
  `location` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`technician_id`),
  UNIQUE INDEX `technician_id_UNIQUE` (`technician_id` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Equipment`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Equipment` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Equipment` (
  `equipment_id` INT NOT NULL AUTO_INCREMENT,
  `purchase_date` DATE NOT NULL,
  `warranty_date` DATE NOT NULL,
  `Department_Department_id` INT NOT NULL,
  `Technician_technician_id` INT NOT NULL,
  PRIMARY KEY (`equipment_id`, `Technician_technician_id`),
  UNIQUE INDEX `equipment_id_UNIQUE` (`equipment_id` ASC) VISIBLE,
  INDEX `fk_Equipment_Department1_idx` (`Department_Department_id` ASC) VISIBLE,
  INDEX `fk_Equipment_Technician1_idx` (`Technician_technician_id` ASC) VISIBLE,
  CONSTRAINT `fk_Equipment_Department1`
    FOREIGN KEY (`Department_Department_id`)
    REFERENCES `GeneticEngineeringDB`.`Department` (`Department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Equipment_Technician1`
    FOREIGN KEY (`Technician_technician_id`)
    REFERENCES `GeneticEngineeringDB`.`Technician` (`technician_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Annotation`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Annotation` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Annotation` (
  `annotation_id` INT NOT NULL AUTO_INCREMENT,
  `category_label` VARCHAR(255) NOT NULL,
  `public_status` TINYINT(1) NOT NULL,
  `Resarcher_researcher_id` INT NOT NULL,
  `Resarcher_User_UserId` INT NOT NULL,
  `Resarcher_Department_Department_id` INT NOT NULL,
  `Genetic Sequence_sequence_id` INT NOT NULL,
  `Genetic Sequence_Dataset_dataset_id` INT NOT NULL,
  `Genetic Sequence_Dataset_Project_Project_id` INT NOT NULL,
  PRIMARY KEY (`annotation_id`),
  UNIQUE INDEX `annotation_id_UNIQUE` (`annotation_id` ASC) VISIBLE,
  INDEX `fk_Annotation_Resarcher1_idx` (`Resarcher_researcher_id` ASC, `Resarcher_User_UserId` ASC, `Resarcher_Department_Department_id` ASC) VISIBLE,
  INDEX `fk_Annotation_Genetic Sequence1_idx` (`Genetic Sequence_sequence_id` ASC, `Genetic Sequence_Dataset_dataset_id` ASC, `Genetic Sequence_Dataset_Project_Project_id` ASC) VISIBLE,
  CONSTRAINT `fk_Annotation_Resarcher1`
    FOREIGN KEY (`Resarcher_researcher_id` , `Resarcher_User_UserId` , `Resarcher_Department_Department_id`)
    REFERENCES `GeneticEngineeringDB`.`Resarcher` (`researcher_id` , `User_UserId` , `Department_Department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Annotation_Genetic Sequence1`
    FOREIGN KEY (`Genetic Sequence_sequence_id` , `Genetic Sequence_Dataset_dataset_id` , `Genetic Sequence_Dataset_Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Genetic Sequence` (`sequence_id` , `Dataset_dataset_id` , `Dataset_Project_Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Variant`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Variant` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Variant` (
  `variant_id` INT NOT NULL AUTO_INCREMENT,
  `confidence_score` FLOAT NOT NULL,
  `type` VARCHAR(255) NOT NULL,
  `Genetic Sequence_sequence_id` INT NOT NULL,
  `Genetic Sequence_Dataset_dataset_id` INT NOT NULL,
  `Genetic Sequence_Dataset_Project_Project_id` INT NOT NULL,
  PRIMARY KEY (`variant_id`),
  UNIQUE INDEX `variant_id_UNIQUE` (`variant_id` ASC) VISIBLE,
  INDEX `fk_Variant_Genetic Sequence1_idx` (`Genetic Sequence_sequence_id` ASC, `Genetic Sequence_Dataset_dataset_id` ASC, `Genetic Sequence_Dataset_Project_Project_id` ASC) VISIBLE,
  CONSTRAINT `fk_Variant_Genetic Sequence1`
    FOREIGN KEY (`Genetic Sequence_sequence_id` , `Genetic Sequence_Dataset_dataset_id` , `Genetic Sequence_Dataset_Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Genetic Sequence` (`sequence_id` , `Dataset_dataset_id` , `Dataset_Project_Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Maintenance Record`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Maintenance Record` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Maintenance Record` (
  `record_id` INT NOT NULL AUTO_INCREMENT,
  `logged_date` DATE NOT NULL,
  `resolution_date` DATE NOT NULL,
  `Equipment_equipment_id` INT NOT NULL,
  `Technician_technician_id` INT NOT NULL,
  PRIMARY KEY (`record_id`),
  UNIQUE INDEX `record_id_UNIQUE` (`record_id` ASC) VISIBLE,
  INDEX `fk_Maintenance Record_Equipment1_idx` (`Equipment_equipment_id` ASC) VISIBLE,
  INDEX `fk_Maintenance Record_Technician1_idx` (`Technician_technician_id` ASC) VISIBLE,
  CONSTRAINT `fk_Maintenance Record_Equipment1`
    FOREIGN KEY (`Equipment_equipment_id`)
    REFERENCES `GeneticEngineeringDB`.`Equipment` (`equipment_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Maintenance Record_Technician1`
    FOREIGN KEY (`Technician_technician_id`)
    REFERENCES `GeneticEngineeringDB`.`Technician` (`technician_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Protein expression`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Protein expression` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Protein expression` (
  `expression_id` INT NOT NULL AUTO_INCREMENT,
  `expression_type` VARCHAR(255) NOT NULL,
  `expression_value` FLOAT NOT NULL,
  `Genetic Sequence_sequence_id` INT NOT NULL,
  `Genetic Sequence_Dataset_dataset_id` INT NOT NULL,
  `Genetic Sequence_Dataset_Project_Project_id` INT NOT NULL,
  PRIMARY KEY (`expression_id`, `Genetic Sequence_sequence_id`, `Genetic Sequence_Dataset_dataset_id`, `Genetic Sequence_Dataset_Project_Project_id`),
  UNIQUE INDEX `expression_id_UNIQUE` (`expression_id` ASC) VISIBLE,
  INDEX `fk_Protein expression_Genetic Sequence1_idx` (`Genetic Sequence_sequence_id` ASC, `Genetic Sequence_Dataset_dataset_id` ASC, `Genetic Sequence_Dataset_Project_Project_id` ASC) VISIBLE,
  CONSTRAINT `fk_Protein expression_Genetic Sequence1`
    FOREIGN KEY (`Genetic Sequence_sequence_id` , `Genetic Sequence_Dataset_dataset_id` , `Genetic Sequence_Dataset_Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Genetic Sequence` (`sequence_id` , `Dataset_dataset_id` , `Dataset_Project_Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Composite Dataset`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Composite Dataset` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Composite Dataset` (
  `composite_id` INT NOT NULL AUTO_INCREMENT,
  `composite_name` VARCHAR(255) NOT NULL,
  `composite_description` MEDIUMTEXT NOT NULL,
  PRIMARY KEY (`composite_id`),
  UNIQUE INDEX `composite_id_UNIQUE` (`composite_id` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Research Phase`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Research Phase` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Research Phase` (
  `phase_id` INT NOT NULL AUTO_INCREMENT,
  `phase_name` VARCHAR(255) NOT NULL,
  `phase_description` MEDIUMTEXT NOT NULL,
  `Protein expression_expression_id` INT NOT NULL,
  `Protein expression_Genetic Sequence_sequence_id` INT NOT NULL,
  `Protein expression_Genetic Sequence_Dataset_dataset_id` INT NOT NULL,
  `Protein expression_Genetic Sequence_Dataset_Project_Project_id` INT NOT NULL,
  `Composite Dataset_composite_id` INT NOT NULL,
  PRIMARY KEY (`phase_id`),
  UNIQUE INDEX `phase_id_UNIQUE` (`phase_id` ASC) VISIBLE,
  INDEX `fk_Research Phase_Protein expression1_idx` (`Protein expression_expression_id` ASC, `Protein expression_Genetic Sequence_sequence_id` ASC, `Protein expression_Genetic Sequence_Dataset_dataset_id` ASC, `Protein expression_Genetic Sequence_Dataset_Project_Project_id` ASC) VISIBLE,
  INDEX `fk_Research Phase_Composite Dataset1_idx` (`Composite Dataset_composite_id` ASC) VISIBLE,
  CONSTRAINT `fk_Research Phase_Protein expression1`
    FOREIGN KEY (`Protein expression_expression_id` , `Protein expression_Genetic Sequence_sequence_id` , `Protein expression_Genetic Sequence_Dataset_dataset_id` , `Protein expression_Genetic Sequence_Dataset_Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Protein expression` (`expression_id` , `Genetic Sequence_sequence_id` , `Genetic Sequence_Dataset_dataset_id` , `Genetic Sequence_Dataset_Project_Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Research Phase_Composite Dataset1`
    FOREIGN KEY (`Composite Dataset_composite_id`)
    REFERENCES `GeneticEngineeringDB`.`Composite Dataset` (`composite_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Budget`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Budget` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Budget` (
  `budget_id` INT NOT NULL AUTO_INCREMENT,
  `amount` FLOAT NOT NULL,
  `allocation_date` DATE NOT NULL,
  `Project_Project_id` INT NOT NULL,
  PRIMARY KEY (`budget_id`, `Project_Project_id`),
  UNIQUE INDEX `budget_id_UNIQUE` (`budget_id` ASC) VISIBLE,
  INDEX `fk_Budget_Project1_idx` (`Project_Project_id` ASC) VISIBLE,
  CONSTRAINT `fk_Budget_Project1`
    FOREIGN KEY (`Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Project` (`Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Subproject`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Subproject` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Subproject` (
  `subproject_id` INT NOT NULL AUTO_INCREMENT,
  `subproject_name` VARCHAR(255) NOT NULL,
  `subproject_description` MEDIUMTEXT NOT NULL,
  `Project_Project_id` INT NOT NULL,
  PRIMARY KEY (`subproject_id`),
  UNIQUE INDEX `subproject_id_UNIQUE` (`subproject_id` ASC) VISIBLE,
  INDEX `fk_Subproject_Project1_idx` (`Project_Project_id` ASC) VISIBLE,
  CONSTRAINT `fk_Subproject_Project1`
    FOREIGN KEY (`Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Project` (`Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Resarcher_has_Project`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Resarcher_has_Project` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Resarcher_has_Project` (
  `Resarcher_researcher_id` INT NOT NULL,
  `Resarcher_User_UserId` INT NOT NULL,
  `Resarcher_Department_Department_id` INT NOT NULL,
  `Project_Project_id` INT NOT NULL,
  PRIMARY KEY (`Resarcher_researcher_id`, `Resarcher_User_UserId`, `Resarcher_Department_Department_id`, `Project_Project_id`),
  INDEX `fk_Resarcher_has_Project_Project1_idx` (`Project_Project_id` ASC) VISIBLE,
  INDEX `fk_Resarcher_has_Project_Resarcher1_idx` (`Resarcher_researcher_id` ASC, `Resarcher_User_UserId` ASC, `Resarcher_Department_Department_id` ASC) VISIBLE,
  CONSTRAINT `fk_Resarcher_has_Project_Resarcher1`
    FOREIGN KEY (`Resarcher_researcher_id` , `Resarcher_User_UserId` , `Resarcher_Department_Department_id`)
    REFERENCES `GeneticEngineeringDB`.`Resarcher` (`researcher_id` , `User_UserId` , `Department_Department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Resarcher_has_Project_Project1`
    FOREIGN KEY (`Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Project` (`Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Resarcher_has_Dataset`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Resarcher_has_Dataset` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Resarcher_has_Dataset` (
  `Resarcher_researcher_id` INT NOT NULL,
  `Resarcher_User_UserId` INT NOT NULL,
  `Resarcher_Department_Department_id` INT NOT NULL,
  `Dataset_dataset_id` INT NOT NULL,
  PRIMARY KEY (`Resarcher_researcher_id`, `Resarcher_User_UserId`, `Resarcher_Department_Department_id`, `Dataset_dataset_id`),
  INDEX `fk_Resarcher_has_Dataset_Dataset1_idx` (`Dataset_dataset_id` ASC) VISIBLE,
  INDEX `fk_Resarcher_has_Dataset_Resarcher1_idx` (`Resarcher_researcher_id` ASC, `Resarcher_User_UserId` ASC, `Resarcher_Department_Department_id` ASC) VISIBLE,
  CONSTRAINT `fk_Resarcher_has_Dataset_Resarcher1`
    FOREIGN KEY (`Resarcher_researcher_id` , `Resarcher_User_UserId` , `Resarcher_Department_Department_id`)
    REFERENCES `GeneticEngineeringDB`.`Resarcher` (`researcher_id` , `User_UserId` , `Department_Department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Resarcher_has_Dataset_Dataset1`
    FOREIGN KEY (`Dataset_dataset_id`)
    REFERENCES `GeneticEngineeringDB`.`Dataset` (`dataset_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Resarcher_has_Resarcher`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Resarcher_has_Resarcher` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Resarcher_has_Resarcher` (
  `Resarcher_researcher_id` INT NOT NULL,
  `Resarcher_User_UserId` INT NOT NULL,
  `Resarcher_Department_Department_id` INT NOT NULL,
  `Resarcher_researcher_id1` INT NOT NULL,
  `Resarcher_User_UserId1` INT NOT NULL,
  `Resarcher_Department_Department_id1` INT NOT NULL,
  PRIMARY KEY (`Resarcher_researcher_id`, `Resarcher_User_UserId`, `Resarcher_Department_Department_id`, `Resarcher_researcher_id1`, `Resarcher_User_UserId1`, `Resarcher_Department_Department_id1`),
  INDEX `fk_Resarcher_has_Resarcher_Resarcher2_idx` (`Resarcher_researcher_id1` ASC, `Resarcher_User_UserId1` ASC, `Resarcher_Department_Department_id1` ASC) VISIBLE,
  INDEX `fk_Resarcher_has_Resarcher_Resarcher1_idx` (`Resarcher_researcher_id` ASC, `Resarcher_User_UserId` ASC, `Resarcher_Department_Department_id` ASC) VISIBLE,
  CONSTRAINT `fk_Resarcher_has_Resarcher_Resarcher1`
    FOREIGN KEY (`Resarcher_researcher_id` , `Resarcher_User_UserId` , `Resarcher_Department_Department_id`)
    REFERENCES `GeneticEngineeringDB`.`Resarcher` (`researcher_id` , `User_UserId` , `Department_Department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Resarcher_has_Resarcher_Resarcher2`
    FOREIGN KEY (`Resarcher_researcher_id1` , `Resarcher_User_UserId1` , `Resarcher_Department_Department_id1`)
    REFERENCES `GeneticEngineeringDB`.`Resarcher` (`researcher_id` , `User_UserId` , `Department_Department_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Dataset_has_Composite Dataset`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Dataset_has_Composite Dataset` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Dataset_has_Composite Dataset` (
  `Dataset_dataset_id` INT NOT NULL,
  `Composite Dataset_composite_id` INT NOT NULL,
  PRIMARY KEY (`Dataset_dataset_id`, `Composite Dataset_composite_id`),
  INDEX `fk_Dataset_has_Composite Dataset_Composite Dataset1_idx` (`Composite Dataset_composite_id` ASC) VISIBLE,
  INDEX `fk_Dataset_has_Composite Dataset_Dataset1_idx` (`Dataset_dataset_id` ASC) VISIBLE,
  CONSTRAINT `fk_Dataset_has_Composite Dataset_Dataset1`
    FOREIGN KEY (`Dataset_dataset_id`)
    REFERENCES `GeneticEngineeringDB`.`Dataset` (`dataset_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Dataset_has_Composite Dataset_Composite Dataset1`
    FOREIGN KEY (`Composite Dataset_composite_id`)
    REFERENCES `GeneticEngineeringDB`.`Composite Dataset` (`composite_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Literature_has_Annotation`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Literature_has_Annotation` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Literature_has_Annotation` (
  `Literature_literature_id` INT NOT NULL,
  `Annotation_annotation_id` INT NOT NULL,
  PRIMARY KEY (`Literature_literature_id`, `Annotation_annotation_id`),
  INDEX `fk_Literature_has_Annotation_Annotation1_idx` (`Annotation_annotation_id` ASC) VISIBLE,
  INDEX `fk_Literature_has_Annotation_Literature1_idx` (`Literature_literature_id` ASC) VISIBLE,
  CONSTRAINT `fk_Literature_has_Annotation_Literature1`
    FOREIGN KEY (`Literature_literature_id`)
    REFERENCES `GeneticEngineeringDB`.`Literature` (`literature_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Literature_has_Annotation_Annotation1`
    FOREIGN KEY (`Annotation_annotation_id`)
    REFERENCES `GeneticEngineeringDB`.`Annotation` (`annotation_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GeneticEngineeringDB`.`Project_has_Variant`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `GeneticEngineeringDB`.`Project_has_Variant` ;

CREATE TABLE IF NOT EXISTS `GeneticEngineeringDB`.`Project_has_Variant` (
  `Project_Project_id` INT NOT NULL,
  `Variant_variant_id` INT NOT NULL,
  PRIMARY KEY (`Project_Project_id`, `Variant_variant_id`),
  INDEX `fk_Project_has_Variant_Variant1_idx` (`Variant_variant_id` ASC) VISIBLE,
  INDEX `fk_Project_has_Variant_Project1_idx` (`Project_Project_id` ASC) VISIBLE,
  CONSTRAINT `fk_Project_has_Variant_Project1`
    FOREIGN KEY (`Project_Project_id`)
    REFERENCES `GeneticEngineeringDB`.`Project` (`Project_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Project_has_Variant_Variant1`
    FOREIGN KEY (`Variant_variant_id`)
    REFERENCES `GeneticEngineeringDB`.`Variant` (`variant_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
