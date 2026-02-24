class HrMailer < ApplicationMailer
  default from: "ashwinborkar1997@gmail.com"

  HR_EMAILS = {
    full_stack: ["ashwinborkar1997@gmail.com", "bharteesahare1998@gmail.com"],
    ruby_on_rails: ["heba.abdelradi@ebss.ws", "hr@ekghanti.com", "taniya@msoltechnology.com", "Raju.k@spruceinfotech.com", "sreenivas.boya@hankersystems.in", "nishadhyani47@gmail.com", "ashok@mnrsolutions.in", "kinjal@prakashinfotech.com", "info@brainlyacad.com", "siddheshsubhash.jagtap@wipro.com", "sawan@sorcer.io", "careers@optimworks.com", "suresh@doodleblue.com", "yekata.gshriwas@ust.com", "garima@humanhorizon.co.in","Career@programming.com","hr_executive@esferasoft.com","hr@infosparkles.com","raagamanjari.ilango@mariapps.com","career@orbitbearings.com","jobs@mxpertz.com","anitadsouza.ext@xpheno.com"],
    it_support_engineer: ["ashwinborkar27@gmail.com"],
    data_analyst: [
  "anitadsouza.ext@xpheno.com",
  "debjani.d@2coms.com",
  "Vijaykumar.kadiyam@outlook.com",
  "hr@taggbox.com",
  "shraddha.s@2coms.com",
  "jayant@aielconsulting.com",
  "vikranth.kancharla@amnetdigital.com",
  "arati.deshmukh@sseduks.com",
  "harini.s@xerago.com",
  "social@aimaster.live",
  "Hr@anandchemiceutics.co.in",
  "trivendra.ch@foraysoft.com",
  "shanthi.pltc@gmail.com",
  "anitk@acestackllc.com",
  "aarti.rohila@xebia.com",
  "kavita.c@esolglobal.com",
  "yamini@green-tree.in",
  "harshita@hirealpha.co.in",
  "gokul@prophecytechs.com",
  "hr@hectorbeverages.com",
  "asha@profile-solution.com",
  "durgabhavani.b@acesoftlabs.com",
  "koyel@chervic.in",
  "riddhi.gadhawana@xbyte.io",
  "kiara@ioweb3.in",
  "kavya@collaboratesolutions.com",
  "Syed.Ali1@in.ey.com"
]
  }

  def send_application(application, role_type, recipient_email)
    @application = application
    @role_type = role_type.to_sym
    attach_resume


    mail(
      to: recipient_email,
      subject: "Application for #{@role_type.to_s.titleize} Role"
    )
  end

  private

  def attach_resume
    file_path = Rails.root.join("public", "resumes", "AshwinBorkar2026_jan26.pdf")

    if File.exist?(file_path)
      attachments["AshwinBorkar2026_jan26.pdf"] = File.read(file_path)
    end
  end
end