# Base class for all models; inherits ActiveRecord behavior (DB, validations, etc.).
class ApplicationRecord < ActiveRecord::Base
  # Marks this as the abstract base so only subclasses use the DB table.
  primary_abstract_class
end
