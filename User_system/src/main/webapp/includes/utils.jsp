<%@ page import="java.security.*, java.util.*, javax.mail.*, javax.mail.internet.*, javax.activation.*" %>
<%!
  // --- Hash password ---
  public String hashPassword(String password) throws Exception {
      MessageDigest md = MessageDigest.getInstance("SHA-256");
      byte[] bytes = md.digest(password.getBytes("UTF-8"));
      StringBuilder sb = new StringBuilder();
      for (byte b : bytes) sb.append(String.format("%02x", b));
      return sb.toString();
  }

  // --- Generate random OTP ---
  public String genOTP(int digits) {
      Random rnd = new Random();
      int min = (int) Math.pow(10, digits - 1);
      int max = (int) Math.pow(10, digits) - 1;
      return String.valueOf(rnd.nextInt(max - min + 1) + min);
  }

  // --- Send Email (Gmail SMTP example) ---
  private static final String SMTP_USER = "your_email_here";
  private static final String SMTP_PASS = "your_mail_app_password_here";

  public boolean sendEmail(String to, String subject, String text) {
      try {
          Properties props = new Properties();
          props.put("mail.smtp.auth", "true");
          props.put("mail.smtp.starttls.enable", "true");
          props.put("mail.smtp.host", "smtp.gmail.com");
          props.put("mail.smtp.port", "587");

          Session session = Session.getInstance(props, new javax.mail.Authenticator() {
              protected PasswordAuthentication getPasswordAuthentication() {
                  return new PasswordAuthentication(SMTP_USER, SMTP_PASS);
              }
          });

          Message msg = new MimeMessage(session);
          msg.setFrom(new InternetAddress(SMTP_USER));
          msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
          msg.setSubject(subject);
          msg.setText(text);
          Transport.send(msg);
          return true;
      } catch (Exception e) {
          e.printStackTrace();
          return false;
      }
  }
%>

