# frozen_string_literal: true

class ImportChannel < ApplicationCable::Channel
  def subscribed
    puts "Subscribed to ImportChannel for user #{current_user.id}"
    stream_from "import_channel_#{current_user.id}"
  end

  def unsubscribed
    # Any cleanup needed when channel is unsubscribed
  end
end
