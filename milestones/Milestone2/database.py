import os
import pymysql.cursors

# Database connection configuration
db_host = os.environ["DB_HOST"]
db_username = os.environ["DB_USER"]
db_password = os.environ["DB_PASSWORD"]
db_name = os.environ["DB_NAME"]

class Database:
    @staticmethod
    def connect(bot_name):
      """
          Creates a connection with the database.
          """
      try:
        conn = pymysql.connect(host=db_host,
                               user=db_username,
                               password=db_password,
                               db=db_name,
                               charset="utf8mb4",
                               cursorclass=pymysql.cursors.DictCursor)
        print(f"Bot {bot_name} connected to database {db_name}")
        return conn
      except Exception as err:  # Catching a broader range of exceptions
        print(f"Connection error: {err}")
        return None

    @staticmethod
    def execute_query(query, params=None, fetch=False, fetch_one=False):
        """
        Execute a SQL query on the database.

        :param query: SQL query string.
        :param params: Parameters for the SQL query.
        :param fetch: If True, fetches data from the database.
        :param fetch_one: If True, fetches a single record.
        :return: Query result.
        """
        connection = Database._connect()
        try:
            with connection.cursor() as cursor:
                cursor.execute(query, params)
                if fetch:
                    if fetch_one:
                        return cursor.fetchone()
                    else:
                        return cursor.fetchall()
                else:
                    connection.commit()
        finally:
            connection.close()

    @staticmethod
    def insert(query, params=None):
        """Executes an INSERT query."""
        return Database.execute_query(query, params)

    @staticmethod
    def select(query, params=None, fetch_one=False):
        """Executes a SELECT query."""
        return Database.execute_query(query, params, fetch=True, fetch_one=fetch_one)

    @staticmethod
    def update(query, params=None):
        """Executes an UPDATE query."""
        return Database.execute_query(query, params)

    @staticmethod
    def delete(query, params=None):
        """Executes a DELETE query."""
        return Database.execute_query(query, params)

class Queries:
    CREATE_USER = "INSERT INTO User (Name, dob, Resarcher_researcher_id, Resarcher_User_UserId, Resarcher_Department_Department_id) VALUES (%s, %s, %s, %s, %s)"
    READ_USER = "SELECT * FROM User WHERE UserId = %s"
    UPDATE_USER = "UPDATE User SET Name = %s, dob = %s WHERE UserId = %s"
    DELETE_USER = "DELETE FROM User WHERE UserId = %s"



    CREATE_RESEARCHER = "INSERT INTO Resarcher (specialization, department_id, user_id, User_UserId, Department_Department_id, Specialization_specialization_id, Role_role_id) VALUES (%s, %s, %s, %s, %s, %s, %s)"
    READ_RESEARCHER = "SELECT * FROM Resarcher WHERE researcher_id = %s"
    UPDATE_RESEARCHER = "UPDATE Resarcher SET specialization = %s, department_id = %s WHERE researcher_id = %s"
    DELETE_RESEARCHER = "DELETE FROM Resarcher WHERE researcher_id = %s"

  


    CREATE_PROJECT = "INSERT INTO Project (start_date, end_date, Literature_literature_id) VALUES (%s, %s, %s)"
    READ_PROJECT = "SELECT * FROM Project WHERE Project_id = %s"
    UPDATE_PROJECT = "UPDATE Project SET start_date = %s, end_date = %s WHERE Project_id = %s"
    DELETE_PROJECT = "DELETE FROM Project WHERE Project_id = %s"
  



    CREATE_DEPARTMENT = "INSERT INTO Department (location, research_objectives) VALUES (%s, %s)"
    READ_DEPARTMENT = "SELECT * FROM Department WHERE Department_id = %s"
    UPDATE_DEPARTMENT = "UPDATE Department SET location = %s, research_objectives = %s WHERE Department_id = %s"
    DELETE_DEPARTMENT = "DELETE FROM Department WHERE Department_id = %s"



    CREATE_DATASET = "INSERT INTO Dataset (status, creation_date, Project_Project_id, Metadata_metadata_id) VALUES (%s, %s, %s, %s)"
    READ_DATASET = "SELECT * FROM Dataset WHERE dataset_id = %s"
    UPDATE_DATASET = "UPDATE Dataset SET status = %s, creation_date = %s WHERE dataset_id = %s"
    DELETE_DATASET = "DELETE FROM Dataset WHERE dataset_id = %s"


    CREATE_PARTICIPANT_FEEDBACK = "INSERT INTO `Participant Feedback` (Comments, FullName, FeedbackSequence) VALUES (%s, %s, %s)"
    READ_PARTICIPANT_FEEDBACK = "SELECT * FROM `Participant Feedback` WHERE FeedbackSequence = %s"
    UPDATE_PARTICIPANT_FEEDBACK = "UPDATE `Participant Feedback` SET Comments = %s, FullName = %s WHERE FeedbackSequence = %s"
    DELETE_PARTICIPANT_FEEDBACK = "DELETE FROM `Participant Feedback` WHERE FeedbackSequence = %s"



    CREATE_ASSET = "INSERT INTO Asset (DatePurchased, Value, AssetType, AssetId, User_UserId) VALUES (%s, %s, %s, %s, %s)"
    READ_ASSET = "SELECT * FROM Asset WHERE AssetId = %s"
    UPDATE_ASSET = "UPDATE Asset SET DatePurchased = %s, Value = %s, AssetType = %s WHERE AssetId = %s"
    DELETE_ASSET = "DELETE FROM Asset WHERE AssetId = %s"



    CREATE_FACILITY = "INSERT INTO Facility (UsageType, Size, Location, FacilityID, Asset_AssetId) VALUES (%s, %s, %s, %s, %s)"
    READ_FACILITY = "SELECT * FROM Facility WHERE FacilityID = %s"
    UPDATE_FACILITY = "UPDATE Facility SET UsageType = %s, Size = %s, Location = %s WHERE FacilityID = %s"
    DELETE_FACILITY = "DELETE FROM Facility WHERE FacilityID = %s"



    CREATE_TRAINING_PROGRAM = "INSERT INTO `Training Program` (Duration, TrainingID, TrainingName, Facility_FacilityId, Employee_EmployeeId) VALUES (%s, %s, %s, %s, %s)"
    READ_TRAINING_PROGRAM = "SELECT * FROM `Training Program` WHERE TrainingID = %s"
    UPDATE_TRAINING_PROGRAM = "UPDATE `Training Program` SET Duration = %s, TrainingName = %s WHERE TrainingID = %s"
    DELETE_TRAINING_PROGRAM = "DELETE FROM `Training Program` WHERE TrainingID = %s"



    CREATE_NOTIFICATION = "INSERT INTO Notification (Content, Frequency, Type, NotificationID) VALUES (%s, %s, %s, %s)"
    READ_NOTIFICATION = "SELECT * FROM Notification WHERE NotificationID = %s"
    UPDATE_NOTIFICATION = "UPDATE Notification SET Content = %s, Frequency = %s, Type = %s WHERE NotificationID = %s"
    DELETE_NOTIFICATION = "DELETE FROM Notification WHERE NotificationID = %s"



    CREATE_PROTEIN_EXPRESSION = "INSERT INTO `Protein expression` (expression_type, expression_value, Genetic Sequence_sequence_id) VALUES (%s, %s, %s)"
    READ_PROTEIN_EXPRESSION = "SELECT * FROM `Protein expression` WHERE expression_id = %s"
    UPDATE_PROTEIN_EXPRESSION = "UPDATE `Protein expression` SET expression_type = %s, expression_value = %s WHERE expression_id = %s"
    DELETE_PROTEIN_EXPRESSION = "DELETE FROM `Protein expression` WHERE expression_id = %s"


    CREATE_COMPOSITE_DATASET = "INSERT INTO `Composite Dataset` (composite_name, composite_description) VALUES (%s, %s)"
    READ_COMPOSITE_DATASET = "SELECT * FROM `Composite Dataset` WHERE composite_id = %s"
    UPDATE_COMPOSITE_DATASET = "UPDATE `Composite Dataset` SET composite_name = %s, composite_description = %s WHERE composite_id = %s"
    DELETE_COMPOSITE_DATASET = "DELETE FROM `Composite Dataset` WHERE composite_id = %s"



    CREATE_RESEARCH_PHASE = "INSERT INTO `Research Phase` (phase_name, phase_description, `Protein expression_expression_id`) VALUES (%s, %s, %s)"
    READ_RESEARCH_PHASE = "SELECT * FROM `Research Phase` WHERE phase_id = %s"
    UPDATE_RESEARCH_PHASE = "UPDATE `Research Phase` SET phase_name = %s, phase_description = %s WHERE phase_id = %s"
    DELETE_RESEARCH_PHASE = "DELETE FROM `Research Phase` WHERE phase_id = %s"



    CREATE_BUDGET = "INSERT INTO Budget (amount, allocation_date, Project_Project_id) VALUES (%s, %s, %s)"
    READ_BUDGET = "SELECT * FROM Budget WHERE budget_id = %s"
    UPDATE_BUDGET = "UPDATE Budget SET amount = %s, allocation_date = %s WHERE budget_id = %s"
    DELETE_BUDGET = "DELETE FROM Budget WHERE budget_id = %s"



    CREATE_SUBPROJECT = "INSERT INTO Subproject (subproject_name, subproject_description, Project_Project_id) VALUES (%s, %s, %s)"
    READ_SUBPROJECT = "SELECT * FROM Subproject WHERE subproject_id = %s"
    UPDATE_SUBPROJECT = "UPDATE Subproject SET subproject_name = %s, subproject_description = %s WHERE subproject_id = %s"
    DELETE_SUBPROJECT = "DELETE FROM Subproject WHERE subproject_id = %s"
GET_RECENT_VERIFIED_SEQUENCES = """
    SELECT s.sequence_id, s.verification_date, CONCAT(r.first_name, ' ', r.last_name) AS verified_by
    FROM GeneticSequence s
    JOIN Researcher r ON s.researcher_id = r.researcher_id
    WHERE s.verification_date >= CURDATE() - INTERVAL 1 MONTH
"""

GET_PROJECT_DATASET_SUMMARY = """
    SELECT p.Project_id, COUNT(d.dataset_id) as dataset_count
    FROM Project p
    JOIN Dataset d ON p.Project_id = d.Project_Project_id
    GROUP BY p.Project_id
    HAVING COUNT(d.dataset_id) > 1
"""
GET_DEPARTMENT_EQUIPMENT_INVENTORY = """
    SELECT d.Department_id, COUNT(a.AssetId) as equipment_count
    FROM Department d
    JOIN Asset a ON d.Department_id = a.Department_Department_id
    GROUP BY d.Department_id
    HAVING COUNT(a.AssetId) > (SELECT AVG(equipment_count) FROM (
        SELECT COUNT(a.AssetId) as equipment_count
        FROM Department d
        JOIN Asset a ON d.Department_id = a.Department_Department_id
        GROUP BY d.Department_id
    ) AS avg_count)
"""
UPDATE_RESEARCHER_SPECIALIZATION = "UPDATE Researcher SET specialization = %s WHERE researcher_id = %s"
DATASET_CREATION_METADATA_TRIGGER = """
CREATE TRIGGER IF NOT EXISTS dataset_creation_metadata_trigger
AFTER INSERT ON Dataset
FOR EACH ROW
BEGIN
    -- Insert metadata for the newly created dataset
    INSERT INTO Metadata (dataset_id, creation_date, ...) VALUES (NEW.dataset_id, NOW(), ...);
END;
"""

SUBPROJECT_INITIALIZATION_TRIGGER = """
CREATE TRIGGER IF NOT EXISTS subproject_initialization_trigger
AFTER INSERT ON Project
FOR EACH ROW
BEGIN
    -- Insert a subproject for the newly initiated project
    INSERT INTO Subproject (subproject_name, subproject_description, Project_Project_id) VALUES ('New Subproject', 'Description', NEW.Project_id);
END;
"""


SEQUENCE_VERIFICATION_STATUS_LOG_TRIGGER = """
CREATE TRIGGER IF NOT EXISTS sequence_verification_status_log_trigger
AFTER UPDATE ON GeneticSequence
FOR EACH ROW
BEGIN
    -- Insert a log entry when the verification status changes
    IF NEW.verification_status <> OLD.verification_status THEN
        INSERT INTO SequenceStatusLog (sequence_id, old_status, new_status, change_date) VALUES (NEW.sequence_id, OLD.verification_status, NEW.verification_status, NOW());
    END IF;
END;
"""

PROJECT_COMPLETION_DATE_TRIGGER = """
CREATE TRIGGER IF NOT EXISTS project_completion_date_trigger
AFTER INSERT ON Dataset
FOR EACH ROW
BEGIN
    -- Update the project's end date when a new dataset is inserted
    UPDATE Project SET end_date = NOW() WHERE Project_id = NEW.Project_Project_id;
END;
"""

AVERAGE_CONFIDENCE_SCORE_PROCEDURE = """
CREATE PROCEDURE IF NOT EXISTS calculate_average_confidence_score()
BEGIN
    DECLARE total_score DECIMAL(10, 2) DEFAULT 0;
    DECLARE num_variants INT DEFAULT 0;

    -- Calculate the total score and count of variants
    SELECT SUM(confidence_score), COUNT(*) INTO total_score, num_variants FROM Variant;

    -- Calculate the average confidence score
    IF num_variants > 0 THEN
        SELECT total_score / num_variants AS average_score;
    ELSE
        SELECT NULL AS average_score;
    END IF;
END;
"""
DEPARTMENT_LOCATION_UPDATE_TRIGGER = """
CREATE TRIGGER IF NOT EXISTS department_location_update_trigger
AFTER UPDATE ON Department
FOR EACH ROW
BEGIN
    -- Cascade updates to related equipment when the department's location changes
    UPDATE Asset SET location = NEW.location WHERE Department_Department_id = NEW.Department_id;
END;
"""

DATASET_DEPRECATION_CLEANUP_QUERY = """
-- Implement a complex query or trigger to handle dataset deprecation and related data removal
-- Example: Remove deprecated datasets and related records
DELETE FROM Dataset WHERE status = 'Deprecated';

-- Optionally, remove other related records if needed
-- DELETE FROM RelatedTable WHERE dataset_id IN (SELECT dataset_id FROM Dataset WHERE status = 'Deprecated');
"""
