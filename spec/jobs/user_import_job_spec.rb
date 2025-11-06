# frozen_string_literal: true

require 'rails_helper'
require 'csv'

RSpec.describe UserImportJob, type: :job do
  include ActiveJob::TestHelper

  let(:user_import) do
    user_import = create(:user_import)
    file = Tempfile.new(['users', '.csv'])
    CSV.open(file, 'w') do |csv|
      csv << %w[full_name email password]
      csv << ['John Doe', 'john.doe@example.com', 'password']
      csv << ['Jane Doe', 'jane.doe@example.com', 'password']
    end
    file.rewind
    user_import.file.attach(io: file, filename: 'users.csv', content_type: 'text/csv')
    user_import
  end

  before { User.delete_all }

  after do
    clear_enqueued_jobs
    clear_performed_jobs
  end

  it 'creates users from a csv file' do
    expect do
      perform_enqueued_jobs do
        described_class.perform_later(user_import.id, 1) # user_id can be arbitrary for this test
      end
    end.to change(User, :count).by(2)
  end

  it 'broadcasts the progress' do
    user = create(:user)
    expect do
      perform_enqueued_jobs do
        described_class.perform_later(user_import.id, user.id)
      end
    end.to have_broadcasted_to("import_channel_#{user.id}").with(progress: 100)
  end
end
