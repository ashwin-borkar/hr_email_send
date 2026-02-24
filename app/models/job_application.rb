class JobApplication < ApplicationRecord
  after_create :send_new_application_email
  after_update :send_status_email
  has_one_attached :resume

  private

  # def send_new_application_email
  #   HrMailer.send_application(self, :full_stack).deliver_now
  # end


  def send_new_application_email
    role = :full_stack
    recipients = HrMailer::HR_EMAILS[role] || ["hr@gmail.com"]

    recipients.each do |email|
      HrMailer.send_application(self, role, email).deliver_now
    end
  end

  def send_status_email
    HrMailer.status_update(self).deliver_now if saved_change_to_status?
  end
end
