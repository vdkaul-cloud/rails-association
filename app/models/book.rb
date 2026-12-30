class Book < ApplicationRecord
  belongs_to :author, optional: true

  # byebug

  validates :title, presence: true

  # validation callbacks
  before_validation :format_title
  after_validation :validation_message

  # save callbacks
  before_save :set_availability

  before_save :check_price, if: :expensive_book, unless: !:available

  around_save :track_save
  after_save :book_saved_message

  # create callbacks
  before_create :create_message
  around_create :track_creation
  after_create :book_created_message

  # update callbacks
  before_update :before_update_message
  around_update :track_update
  after_update :after_update_message

  before_update do |message|
    Rails.logger.info("Book is being updated")
  end

  # destroy callbacks
  before_destroy :before_delete_message
  around_destroy :track_deletion
  after_destroy :after_delete_message

  # initialize callbacks
  after_initialize :before_initialize_message
  after_find do |object|
    Rails.logger.info "you have found an object"
  end

  # touch callbacks
  after_touch do |book|
    Rails.logger.info "a book's timestamp was updated"
  end

  # commit callbacks
  after_commit :log_commit
  before_commit :before_commit_message

  private
  def format_title
    self.title = title.capitalize if title.present?
  end

  def validation_message
    Rails.logger.info("validation completed!")
  end

  def set_availability
    self.available = true if available.nil?
  end

  def track_save
    Rails.logger.info("before saving the book")
    yield
    Rails.logger.info("after saving the book")
  end

  def create_message
    Rails.logger.info("a new book is being created!")
  end

  def track_creation
    Rails.logger.info("before creating the book")
    yield
    Rails.logger.info("after creating the book")
  end

  def book_created_message
    Rails.logger.info("book created successfully!")
  end

  def book_saved_message
    Rails.logger.info("book saved successfully!")
  end

  def before_update_message
    Rails.logger.info("book is about to be updated!")
  end

  def track_update
    Rails.logger.info("before updating book")
    yield
    Rails.logger.info("after updating book")
  end

  def after_update_message
    Rails.logger.info("book updated successfully!")
  end

  def before_delete_message
    Rails.logger.info("book is about to be deleted!")
  end

  def track_deletion
    Rails.logger.info("before deleting book")
    yield
    Rails.logger.info("after deleting book")
  end

  def after_delete_message
    Rails.logger.info("book deleted successfully!")
  end

  def before_initialize_message
    Rails.logger.info("a book object is being initialized!")
  end

  def expensive_book
    price.present? && price > 500
  end

  def check_price
    Rails.logger.info("this is an expensive book")
  end

  def log_commit
    Rails.logger.info("After commit triggered")
  end

  def before_commit_message
    Rails.logger.info("Before commit message")
  end
end
