package com.hotel.util;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class CorreoUtil {

    private static final String REMITENTE = "drfirepro7@gmail.com";
    private static final String APP_PASS = "uftznuveecpvejwp";

    private static Session session() {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        return Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(REMITENTE, APP_PASS);
            }
        });
    }

    public static void enviarBienvenida(String destinatario, String nombre) throws MessagingException {
        String asunto = "Bienvenido a HotelTrabajoFinal";
        String html = "<div style='font-family:Arial,sans-serif'>"
                + "<h2 style='color:#0d6efd'>HotelTrabajoFinal 🏨</h2>"
                + "<p>Hola <b>" + nombre + "</b>, tu registro fue exitoso. ¡Gracias por unirte!</p>"
                + "</div>";
        enviarHTML(destinatario, asunto, html);
    }

    public static void enviarNotificacionReservaCliente(String destinatario, String nombre, String detalle) throws MessagingException {
        String asunto = "Confirmación de reserva - HotelTrabajoFinal";
        String html = "<div style='font-family:Arial,sans-serif'>"
                + "<h2 style='color:#0d6efd'>Reserva confirmada</h2>"
                + "<p>Hola <b>" + nombre + "</b>, hemos registrado tu reserva.</p>"
                + "<pre style='background:#f8f9fa;padding:12px;border:1px solid #eee'>" + detalle + "</pre>"
                + "</div>";
        enviarHTML(destinatario, asunto, html);
    }

    public static void enviarNotificacionReservaAdmin(String nombreCliente, String detalle) throws MessagingException {
        String asunto = "Nueva reserva creada";
        String html = "<div style='font-family:Arial,sans-serif'>"
                + "<h2 style='color:#0d6efd'>Nueva reserva</h2>"
                + "<p>Cliente: <b>" + nombreCliente + "</b></p>"
                + "<pre style='background:#f8f9fa;padding:12px;border:1px solid #eee'>" + detalle + "</pre>"
                + "</div>";
        enviarHTML("admin@hotel.com", asunto, html);
    }

    private static void enviarHTML(String to, String subject, String html) throws MessagingException {
        Message msg = new MimeMessage(session());
        msg.setFrom(new InternetAddress(REMITENTE));
        msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
        msg.setSubject(subject);
        msg.setContent(html, "text/html; charset=UTF-8");
        Transport.send(msg);
    }
}
