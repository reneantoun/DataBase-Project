"""
In this file you must implement all your database models.
If you need to use the methods from your database.py call them
statically. For instance:
       # opens a new connection to your database
       connection = Database.connect()
       # closes the previous connection to avoid memory leaks
       connection.close()
"""

from database import Database
from database import Queries  

class UserModel:
    """
    Model for interacting with the User table.
    """

    @staticmethod
    def create_user(name, dob, researcher_id, user_user_id, department_department_id):
        query = Queries.CREATE_USER
        params = (name, dob, researcher_id, user_user_id, department_department_id)
        return Database.execute_query(query, params)

    @staticmethod
    def read_user(user_id):
        query = Queries.READ_USER
        params = (user_id,)
        return Database.execute_query(query, params, fetch=True, fetch_one=True)

    @staticmethod
    def update_user(name, dob, user_id):
        query = Queries.UPDATE_USER
        params = (name, dob, user_id)
        return Database.execute_query(query, params)

    @staticmethod
    def delete_user(user_id):
        query = Queries.DELETE_USER
        params = (user_id,)
        return Database.execute_query(query, params)


class ResearcherModel:
    """
    Model for interacting with the Researcher table.
    """

    @staticmethod
    def create_researcher(specialization, department_id, user_id, user_user_id, department_department_id, specialization_specialization_id, role_role_id):
        query = Queries.CREATE_RESEARCHER
        params = (specialization, department_id, user_id, user_user_id, department_department_id, specialization_specialization_id, role_role_id)
        return Database.execute_query(query, params)

    @staticmethod
    def read_researcher(researcher_id):
        query = Queries.READ_RESEARCHER
        params = (researcher_id,)
        return Database.execute_query(query, params, fetch=True, fetch_one=True)

    @staticmethod
    def update_researcher(specialization, department_id, researcher_id):
        query = Queries.UPDATE_RESEARCHER
        params = (specialization, department_id, researcher_id)
        return Database.execute_query(query, params)

    @staticmethod
    def delete_researcher(researcher_id):
        query = Queries.DELETE_RESEARCHER
        params = (researcher_id,)
        return Database.execute_query(query, params)

@staticmethod
def update_researcher_specialization(researcher_id, new_specialization):
    specialization_update_query = Queries.UPDATE_RESEARCHER_SPECIALIZATION
    Database.update(specialization_update_query, (new_specialization, researcher_id))

@staticmethod
def delete_unassociated_researchers():
    query = """
        DELETE FROM Researcher
        WHERE researcher_id NOT IN (
            SELECT researcher_id
            FROM Project
        )
    """
    return Database.execute_query(query)
  
class ProjectModel:
    """
    Model for interacting with the Project table.
    """

    @staticmethod
    def create_project(start_date, end_date, literature_literature_id):
        query = Queries.CREATE_PROJECT
        params = (start_date, end_date, literature_literature_id)
        return Database.execute_query(query, params)

    @staticmethod
    def read_project(project_id):
        query = Queries.READ_PROJECT
        params = (project_id,)
        return Database.execute_query(query, params, fetch=True, fetch_one=True)

    @staticmethod
    def update_project(start_date, end_date, project_id):
        query = Queries.UPDATE_PROJECT
        params = (start_date, end_date, project_id)
        return Database.execute_query(query, params)

    @staticmethod
    def delete_project(project_id):
        query = Queries.DELETE_PROJECT
        params = (project_id,)
        return Database.execute_query(query, params)

@staticmethod
def get_active_projects_summary():
    query = Queries.GET_ACTIVE_PROJECTS_SUMMARY
    return Database.select(query)

@staticmethod
def get_project_dataset_summary():
    query = Queries.GET_PROJECT_DATASET_SUMMARY
    return Database.select(query)
  
class DepartmentModel:
    """
    Model for interacting with the Department table.
    """

    @staticmethod
    def create_department(location, research_objectives):
        query = Queries.CREATE_DEPARTMENT
        params = (location, research_objectives)
        return Database.execute_query(query, params)

    @staticmethod
    def read_department(department_id):
        query = Queries.READ_DEPARTMENT
        params = (department_id,)
        return Database.execute_query(query, params, fetch=True, fetch_one=True)

    @staticmethod
    def update_department(location, research_objectives, department_id):
        query = Queries.UPDATE_DEPARTMENT
        params = (location, research_objectives, department_id)
        return Database.execute_query(query, params)

    @staticmethod
    def delete_department(department_id):
        query = Queries.DELETE_DEPARTMENT
        params = (department_id,)
        return Database.execute_query(query, params)

@staticmethod
def get_department_equipment_inventory():
    query = Queries.GET_DEPARTMENT_EQUIPMENT_INVENTORY
    return Database.select(query)
  


class DatasetModel:
    """
    Model for interacting with the Dataset table.
    """

    @staticmethod
    def create_dataset(status, creation_date, project_project_id, metadata_metadata_id):
        query = Queries.CREATE_DATASET
        params = (status, creation_date, project_project_id, metadata_metadata_id)
        return Database.execute_query(query, params)

    @staticmethod
    def read_dataset(dataset_id):
        query = Queries.READ_DATASET
        params = (dataset_id,)
        return Database.execute_query(query, params, fetch=True, fetch_one=True)

    @staticmethod
    def update_dataset(status, creation_date, dataset_id):
        query = Queries.UPDATE_DATASET
        params = (status, creation_date, dataset_id)
        return Database.execute_query(query, params)

    @staticmethod
    def delete_dataset(dataset_id):
        query = Queries.DELETE_DATASET
        params = (dataset_id,)
        return Database.execute_query(query, params)

class ParticipantFeedbackModel:
  """
  Model for interacting with the Participant Feedback table.
  """

  @staticmethod
  def create_participant_feedback(comments, full_name, feedback_sequence):
      query = Queries.CREATE_PARTICIPANT_FEEDBACK
      params = (comments, full_name, feedback_sequence)
      return Database.execute_query(query, params)

  @staticmethod
  def read_participant_feedback(feedback_sequence):
      query = Queries.READ_PARTICIPANT_FEEDBACK
      params = (feedback_sequence,)
      return Database.execute_query(query, params, fetch=True, fetch_one=True)

  @staticmethod
  def update_participant_feedback(comments, full_name, feedback_sequence):
      query = Queries.UPDATE_PARTICIPANT_FEEDBACK
      params = (comments, full_name, feedback_sequence)
      return Database.execute_query(query, params)

  @staticmethod
  def delete_participant_feedback(feedback_sequence):
      query = Queries.DELETE_PARTICIPANT_FEEDBACK
      params = (feedback_sequence,)
      return Database.execute_query(query, params)


class AssetModel:
  """
  Model for interacting with the Asset table.
  """

  @staticmethod
  def create_asset(date_purchased, value, asset_type, asset_id, user_user_id):
      query = Queries.CREATE_ASSET
      params = (date_purchased, value, asset_type, asset_id, user_user_id)
      return Database.execute_query(query, params)

  @staticmethod
  def read_asset(asset_id):
      query = Queries.READ_ASSET
      params = (asset_id,)
      return Database.execute_query(query, params, fetch=True, fetch_one=True)

  @staticmethod
  def update_asset(date_purchased, value, asset_type, asset_id):
      query = Queries.UPDATE_ASSET
      params = (date_purchased, value, asset_type, asset_id)
      return Database.execute_query(query, params)

  @staticmethod
  def delete_asset(asset_id):
      query = Queries.DELETE_ASSET
      params = (asset_id,)
      return Database.execute_query(query, params)


class FacilityModel:
  """
  Model for interacting with the Facility table.
  """

  @staticmethod
  def create_facility(usage_type, size, location, facility_id, asset_asset_id):
      query = Queries.CREATE_FACILITY
      params = (usage_type, size, location, facility_id, asset_asset_id)
      return Database.execute_query(query, params)

  @staticmethod
  def read_facility(facility_id):
      query = Queries.READ_FACILITY
      params = (facility_id,)
      return Database.execute_query(query, params, fetch=True, fetch_one=True)

  @staticmethod
  def update_facility(usage_type, size, location, facility_id):
      query = Queries.UPDATE_FACILITY
      params = (usage_type, size, location, facility_id)
      return Database.execute_query(query, params)

  @staticmethod
  def delete_facility(facility_id):
      query = Queries.DELETE_FACILITY
      params = (facility_id,)
      return Database.execute_query(query, params)


class TrainingProgramModel:
  """
  Model for interacting with the Training Program table.
  """

  @staticmethod
  def create_training_program(duration, training_id, training_name, facility_facility_id, employee_employee_id):
      query = Queries.CREATE_TRAINING_PROGRAM
      params = (duration, training_id, training_name, facility_facility_id, employee_employee_id)
      return Database.execute_query(query, params)

  @staticmethod
  def read_training_program(training_id):
      query = Queries.READ_TRAINING_PROGRAM
      params = (training_id,)
      return Database.execute_query(query, params, fetch=True, fetch_one=True)

  @staticmethod
  def update_training_program(duration, training_name, training_id):
      query = Queries.UPDATE_TRAINING_PROGRAM
      params = (duration, training_name, training_id)
      return Database.execute_query(query, params)

  @staticmethod
  def delete_training_program(training_id):
      query = Queries.DELETE_TRAINING_PROGRAM
      params = (training_id,)
      return Database.execute_query(query, params)

class NotificationModel:
  """
  Model for interacting with the Notification table.
  """

  @staticmethod
  def create_notification(content, frequency, type, notification_id):
      query = Queries.CREATE_NOTIFICATION
      params = (content, frequency, type, notification_id)
      return Database.execute_query(query, params)

  @staticmethod
  def read_notification(notification_id):
      query = Queries.READ_NOTIFICATION
      params = (notification_id,)
      return Database.execute_query(query, params, fetch=True, fetch_one=True)

  @staticmethod
  def update_notification(content, frequency, type, notification_id):
      query = Queries.UPDATE_NOTIFICATION
      params = (content, frequency, type, notification_id)
      return Database.execute_query(query, params)

  @staticmethod
  def delete_notification(notification_id):
      query = Queries.DELETE_NOTIFICATION
      params = (notification_id,)
      return Database.execute_query(query, params)


class ProteinExpressionModel:
  """
  Model for interacting with the Protein Expression table.
  """

  @staticmethod
  def create_protein_expression(expression_type, expression_value, sequence_id):
      query = Queries.CREATE_PROTEIN_EXPRESSION
      params = (expression_type, expression_value, sequence_id)
      return Database.execute_query(query, params)

  @staticmethod
  def read_protein_expression(expression_id):
      query = Queries.READ_PROTEIN_EXPRESSION
      params = (expression_id,)
      return Database.execute_query(query, params, fetch=True, fetch_one=True)

  @staticmethod
  def update_protein_expression(expression_type, expression_value, expression_id):
      query = Queries.UPDATE_PROTEIN_EXPRESSION
      params = (expression_type, expression_value, expression_id)
      return Database.execute_query(query, params)

  @staticmethod
  def delete_protein_expression(expression_id):
      query = Queries.DELETE_PROTEIN_EXPRESSION
      params = (expression_id,)
      return Database.execute_query(query, params)

@staticmethod
def create_protein_expression_if_not_exists(expression_type, expression_value, sequence_id):
    # Check if the entry already exists
    check_query = """
        SELECT COUNT(*)
        FROM `Protein expression`
        WHERE expression_type = %s AND expression_value = %s AND sequence_id = %s
    """
    check_params = (expression_type, expression_value, sequence_id)
    exists = Database.execute_query(check_query, check_params, fetch=True, fetch_one=True)

    if exists[0] == 0:
        insert_query = Queries.CREATE_PROTEIN_EXPRESSION
        insert_params = (expression_type, expression_value, sequence_id)
        return Database.execute_query(insert_query, insert_params)
    else:
        return "Duplicate entry exists"


class CompositeDatasetModel:
  """
  Model for interacting with the Composite Dataset table.
  """

  @staticmethod
  def create_composite_dataset(name, description):
      query = Queries.CREATE_COMPOSITE_DATASET
      params = (name, description)
      return Database.execute_query(query, params)

  @staticmethod
  def read_composite_dataset(composite_id):
      query = Queries.READ_COMPOSITE_DATASET
      params = (composite_id,)
      return Database.execute_query(query, params, fetch=True, fetch_one=True)

  @staticmethod
  def update_composite_dataset(name, description, composite_id):
      query = Queries.UPDATE_COMPOSITE_DATASET
      params = (name, description, composite_id)
      return Database.execute_query(query, params)

  @staticmethod
  def delete_composite_dataset(composite_id):
      query = Queries.DELETE_COMPOSITE_DATASET
      params = (composite_id,)
      return Database.execute_query(query, params)

  class ResearchPhaseModel:
    """
    Model for interacting with the Research Phase table.
    """

    @staticmethod
    def create_research_phase(phase_name, phase_description, protein_expression_expression_id, protein_expression_sequence_id, protein_expression_dataset_id, protein_expression_project_id, composite_dataset_id):
        query = Queries.CREATE_RESEARCH_PHASE
        params = (phase_name, phase_description, protein_expression_expression_id, protein_expression_sequence_id, protein_expression_dataset_id, protein_expression_project_id, composite_dataset_id)
        return Database.execute_query(query, params)

    @staticmethod
    def read_research_phase(phase_id):
        query = Queries.READ_RESEARCH_PHASE
        params = (phase_id,)
        return Database.execute_query(query, params, fetch=True, fetch_one=True)

    @staticmethod
    def update_research_phase(phase_name, phase_description, phase_id):
        query = Queries.UPDATE_RESEARCH_PHASE
        params = (phase_name, phase_description, phase_id)
        return Database.execute_query(query, params)

    @staticmethod
    def delete_research_phase(phase_id):
        query = Queries.DELETE_RESEARCH_PHASE
        params = (phase_id,)
        return Database.execute_query(query, params)


  class BudgetModel:
    """
    Model for interacting with the Budget table.
    """

    @staticmethod
    def create_budget(amount, allocation_date, project_project_id):
        query = Queries.CREATE_BUDGET
        params = (amount, allocation_date, project_project_id)
        return Database.execute_query(query, params)

    @staticmethod
    def read_budget(budget_id):
        query = Queries.READ_BUDGET
        params = (budget_id,)
        return Database.execute_query(query, params, fetch=True, fetch_one=True)

    @staticmethod
    def update_budget(amount, allocation_date, budget_id):
        query = Queries.UPDATE_BUDGET
        params = (amount, allocation_date, budget_id)
        return Database.execute_query(query, params)

    @staticmethod
    def delete_budget(budget_id):
        query = Queries.DELETE_BUDGET
        params = (budget_id,)
        return Database.execute_query(query, params)


  class SubprojectModel:
    """
    Model for interacting with the Subproject table.
    """

    @staticmethod
    def create_subproject(subproject_name, subproject_description, project_project_id):
        query = Queries.CREATE_SUBPROJECT
        params = (subproject_name, subproject_description, project_project_id)
        return Database.execute_query(query, params)

    @staticmethod
    def read_subproject(subproject_id):
        query = Queries.READ_SUBPROJECT
        params = (subproject_id,)
        return Database.execute_query(query, params, fetch=True, fetch_one=True)

    @staticmethod
    def update_subproject(subproject_name, subproject_description, subproject_id):
        query = Queries.UPDATE_SUBPROJECT
        params = (subproject_name, subproject_description, subproject_id)
        return Database.execute_query(query, params)

    @staticmethod
    def delete_subproject(subproject_id):
        query = Queries.DELETE_SUBPROJECT
        params = (subproject_id,)
        return Database.execute_query(query, params)
      
    @staticmethod
    def count_active_subprojects(project_id):
          query = """
              SELECT COUNT(*)
              FROM Subproject
              WHERE project_id = %s AND status = 'active'
          """
          params = (project_id,)
          return Database.execute_query(query, params, fetch=True, fetch_one=True)
      
class GeneticSequenceModel:
  @staticmethod
  def get_recent_verified_sequences():
      query = Queries.GET_RECENT_VERIFIED_SEQUENCES
      return Database.select(query)
