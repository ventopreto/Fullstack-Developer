class UserImportJob < ApplicationJob
  queue_as :default

  def perform(file_path)
    spreadsheet = Roo::Spreadsheet.open(file_path)
    header = spreadsheet.row(1)
    (2..spreadsheet.last_row).each do |i|
      row = Hash[[header, spreadsheet.row(i)].transpose]
      user = User.find_or_create_by(email: row["email"]) do |u|
        u.full_name = row["full_name"]
        u.password = u.password_confirmation = SecureRandom.hex(8)
      end
    end
  end
end
