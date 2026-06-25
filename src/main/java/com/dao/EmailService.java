package com.dao;

import java.security.SecureRandom;
import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

public class EmailService {

    private static final String SENDER   = "birthrahul93@gmail.com"; 
    private static final String PASSWORD = "ayylsuyzklzdwymb";       

    public static String generateOTP() {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
        SecureRandom rnd = new SecureRandom();
        StringBuilder otp = new StringBuilder();
        for (int i = 0; i < 6; i++) otp.append(chars.charAt(rnd.nextInt(chars.length())));
        return otp.toString();
    }

    public static String sendOTP(String receiverEmail, String name, String action) {
        String otp = generateOTP();

        Properties props = new Properties();
        props.put("mail.smtp.host",            "smtp.gmail.com");
        props.put("mail.smtp.port",            "587");
        props.put("mail.smtp.auth",            "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session mailSession = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SENDER, PASSWORD);
            }
        });

        try {
            Message msg = new MimeMessage(mailSession);
            msg.setFrom(new InternetAddress(SENDER));
            msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(receiverEmail));
            msg.setSubject("HMS - Email Verification OTP");
            msg.setText(
                "Dear " + name + ",\n\n" +
                "A request has been made to " + action + " in the Hospital Management System.\n\n" +
                "Your One-Time Password is:\n\n" +
                "        " + otp + "\n\n" +
                "This OTP is valid for this session only.\n" +
                "If you did not request this, please contact the hospital admin.\n\n" +
                "Regards,\nHMS System"
            );
            Transport.send(msg);
            return otp;
        } catch (MessagingException e) {
            e.printStackTrace();
            return null;
        }
    }
}
