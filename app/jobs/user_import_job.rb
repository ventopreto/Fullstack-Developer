# frozen_string_literal: true

class UserImportJob < ApplicationJob
  queue_as :default

  def perform(file_path, user_id)
    spreadsheet = Roo::Spreadsheet.open(file_path)
    header = spreadsheet.row(1)
    total_rows = spreadsheet.last_row - 1
    (2..spreadsheet.last_row).each_with_index do |i, index|
      row = Hash[[header, spreadsheet.row(i)].transpose]
      User.find_or_create_by(email: row['email']) do |user|
        user.full_name = row['full_name']
        user.password = row['password']
        user.password_confirmation = row['password']
      end
      progress = ((index + 1).to_f / total_rows * 100).round
      if ((index + 1) % 10).zero? || (index + 1) == total_rows
        ActionCable.server.broadcast("import_channel_#{user_id}",
                                     { progress: progress })
      end
    end
  end
end
