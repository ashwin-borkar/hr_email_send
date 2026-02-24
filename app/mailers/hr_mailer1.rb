class HrMailer < ApplicationMailer
  default from: "ashwinborkar1997@gmail.com"

   HR_EMAILS = {
    ruby_developer: [
      "hr1@gmail.com",
      "hr2@gmail.com"
    ],
    nodejs_developer: [
      "hr3@gmail.com",
      "hr4@gmail.com"
    ],
    support: [
      "support_hr@gmail.com"
    ],
    full_stack: [
      "fs_hr@gmail.com",
      "tech_hr@gmail.com"
    ]
  }

   def new_application(application)
    @application = application

    mail(
      to: "hrcompany@gmail.com",
      subject: "New Job Application Received"
    )
  end



#   def send_application(application, role_type)
#     @application = application
#     @role_type = role_type

#     content = mail_content(role_type)
#     @subject = content[:subject]
#     @body_content = content[:body]

#     attach_resume

#     recipients = HR_EMAILS[role_type] || ["hr@gmail.com"]

#     mail(
#         to: recipients,
#         subject: @subject
#     )
#     end
    
#   def send_application(application, role_type)
#   @application = application
#   @role_type = role_type.to_sym

#   attach_resume

#   recipients = HR_EMAILS[@role_type] || ["hr@gmail.com"]

#   mail(
#     to: recipients,
#     subject: "Application for #{@role_type.to_s.titleize} Role"
#   ) do |format|
#     format.html
#     format.text
#   end
# end


def send_application(application, role_type)
  @application = application
  @role_type = role_type.to_sym

  attach_resume

  recipients = HR_EMAILS[@role_type] || ["hr@gmail.com"]

  mail(
    to: recipients,
    subject: "Application for #{@role_type.to_s.titleize} Role"
  ) do |format|
    format.html
    format.text
  end
end

  private

  def recipient_emails(role_type)
    case role_type
    when :full_stack
      ["fs_hr@company.com", "tech_hr@company.com"]
    when :backend
      ["backend_hr@company.com"]
    when :support
      ["support_hr@company.com", "operations_hr@company.com"]
    else
      ["hr@company.com"]
    end
  end

  def mail_content(role_type)
    case role_type
    when :full_stack
      {
        subject: "Application for Full Stack Developer Role",
        body: full_stack_body
      }
    when :backend
      {
        subject: "Application for Backend Developer Role",
        body: backend_body
      }
    when :support
      {
        subject: "Application for Support Engineer Role",
        body: support_body
      }
    else
    {
      subject: "Application for Software Developer Role",
      body: default_body
    }
    end
  end

  def full_stack_body
    <<~BODY
        Dear Hiring Team,

        I hope you are doing well.

        I am writing to express my interest in Full Stack Developer opportunities within your organization.
        With over 4.5 years of experience designing and delivering scalable web applications, I bring strong
        expertise across both backend and frontend technologies, including Ruby on Rails, Node.js, React,
        RESTful APIs, and cloud deployment on AWS.

        In my current role, I have contributed to end-to-end feature development, performance optimization,
        database design, and production support for high-traffic applications. I enjoy working in collaborative
        environments where engineering excellence, ownership, and continuous learning are valued.

        I would welcome the opportunity to discuss how my experience aligns with your team’s goals.

        Please find my resume attached for your review.

        Thank you for your time and consideration.

        Best regards,
        Ashwin Borkar
        Software Engineer
        Email: ashwinborkar1997@gmail.com
        Phone: 8554968914
    BODY
    end

  def backend_body
  <<~BODY
    Dear Hiring Team,

    I hope you are doing well.

    I am reaching out to express my interest in Backend Developer roles at your organization.
    I have 4.5 years of experience building reliable and scalable backend systems using Ruby on Rails,
    Node.js, PostgreSQL, and cloud infrastructure. My experience includes API architecture, database
    optimization, background job processing, and deployment automation.

    I am particularly passionate about solving complex engineering problems, improving system
    performance, and building maintainable backend services that support business growth.

    I would be excited to contribute my skills to your engineering team.

    Please find my resume attached for your review.

    Thank you for your time and consideration.

    Best regards,
    Ashwin Borkar
    Software Engineer
    Email: ashwinborkar1997@gmail.com
    Phone: XXXXXXXX
  BODY
end

  def support_body
  <<~BODY
    Dear Hiring Team,

    I hope you are doing well.

    I would like to express my interest in the Support Engineer / Production Engineer position
    within your organization. With over 4.5 years of experience in software development and
    production support, I have developed strong expertise in troubleshooting application issues,
    incident resolution, deployments, and system monitoring in live environments.

    My background includes working with Ruby on Rails applications, AWS infrastructure,
    background job systems, and relational databases such as PostgreSQL and MySQL. I am comfortable
    working in high-availability environments and collaborating with cross-functional teams to
    resolve critical production incidents within defined SLAs.

    I am eager to bring my problem-solving mindset and technical expertise to your team.

    Please find my resume attached for your review.

    Thank you for your time and consideration.

    Best regards,
    Ashwin Borkar
    Software Engineer
    Email: ashwinborkar1997@gmail.com
    Phone: XXXXXXXX
  BODY
end

  def default_body
  <<~BODY
    Dear Hiring Team,

    I hope you are doing well.

    I am writing to express my interest in Software Engineer opportunities at your organization.
    With over 4.5 years of experience in developing scalable applications using modern technologies
    such as Ruby on Rails, Node.js, databases, and cloud platforms, I am confident in my ability to
    contribute effectively to your engineering team.

    I am passionate about building high-quality software, solving challenging problems, and
    continuously learning new technologies.

    Please find my resume attached for your review.

    I would welcome the opportunity to discuss how my background aligns with your requirements.

    Thank you for your time and consideration.

    Best regards,
    Ashwin Borkar
    Software Engineer
    Email: ashwinborkar1997@gmail.com
    Phone: XXXXXXXX
  BODY
end

  def attach_resume
    file_path = Rails.root.join("public", "resumes", "AshwinBorkar2026_jan26.pdf")

    if File.exist?(file_path)
      attachments["AshwinBorkar2026_jan26.pdf"] = File.read(file_path)
    end
  end


end