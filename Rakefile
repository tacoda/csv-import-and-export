# This require could go in application.rb in a Rails app
require 'csv'
# This is a mock object to simulate interaction with Rails
require_relative 'user'

namespace :import do
  # task users: :environment do # This gives us access to models, etc. in a rails app
  desc "Import users from csv"
  task :users do
    # More general way for Rails apps since this is a relative path:
    # File.join Rails.root, "users.csv"
    CSV.foreach("users.csv", headers: true, header_converters: :symbol) do |row|
      # Example without headers
      # email, first, last = row
      # user = User.create(email: email, first_name: first, last_name: last)
      # Useful for getting validation errors when working with models
      # puts "#{email} - #{user.errors.full_messages.join(",")}" if user.errors.any?
      # p user
      #
      # Example with headers
      # p row
      # p row["Email"]
      # user = User.create(email: row["Email"], first_name: row["First Name"], last_name: row["Last Name"])
      # p user
      # user = User.new(email: row["Email"], first_name: row["First Name"], last_name: row["Last Name"])
      # if user.save
        # counter += 1
      # else
        # puts "#{email} - #{user.errors.full_messages.join(",")}" if user.errors.any?
      # end
      # user = User.new(
        # email: row[:email],
        # first_name: row[:first_name],
        # last_name: row[:last_name]
      # )
      # user = User.new(**row.to_hash.slice(:email, :first_name, :last_name))
      # p user
      # Updating users without duplicates as it would be in Rails
      # user = User.where(email: row[:email]).first_or_initialize
      # user.assign_attributes(**row.to_hash.slice(:email, :first_name, :last_name))
      user = User.assign_from_row(row)
      p user
    end
  end
end
