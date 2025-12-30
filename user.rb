require 'csv'

class User
  attr_reader :email, :first_name, :last_name

  # def initialize(email:, first_name:, last_name:)
  def initialize(**kwargs)
    @email, @first_name, @last_name = kwargs[:email], kwargs[:first_name], kwargs[:last_name]
  end

  def self.all
    [
      new(email: 'asdf@asdf.com', first_name: 'asdf', last_name: 'asdf'),
      new(email: 'asdf@example.com', first_name: 'first', last_name: 'last')
    ]
  end

  def self.create(email:, first_name:, last_name:)
    new(email: email, first_name: first_name, last_name: last_name)
  end

  def self.assign_from_row(row)
    # user = User.where(email: row[:email]).first_or_initialize
    # user.assign_attributes(**row.to_hash.slice(:email, :first_name, :last_name))
    # user
    new(email: row[:email], first_name: row[:first_name], last_name: row[:last_name])
  end

  def self.to_csv
    attributes = %w{email first_name last_name name}
    CSV.generate(headers: true) do |csv|
      csv << attributes

      all.each do |user|
        csv << attributes.map { |attr| user.send(attr) }
      end
    end
  end

  def name
    first_name + ' ' + last_name
  end
end
