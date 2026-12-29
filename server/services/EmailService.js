import nodemailer from "nodemailer";

export const transporter = nodemailer.createTransport({
  host: "smtp.office365.com",
  port: 587,
  secure: false,
  auth: {
    user: process.env.EMAIL_USER,
    pass: process.env.EMAIL_PASS,
  },
});

export const getTicketThreadId = (ticketNumber) =>
  `<ticket-${String(ticketNumber || "").trim()}@ubix.com.ph>`;

export const sendEmail = async ({
  to,
  cc,
  bcc,
  replyTo,
  subject,
  html,
  attachments,
  messageId,
  inReplyTo,
  references,
}) => {
  try {
    const cleanEmailList = (emails) => {
      if (!emails) return undefined;
      if (typeof emails === 'string') {
        return emails.split(',').map(e => e.trim()).filter(e => e).join(',');
      }
      return emails;
    };

    await transporter.sendMail({
      from: `"UBIX Helpdesk" <${process.env.EMAIL_USER}>`,
      to: cleanEmailList(to),
      cc: cleanEmailList(cc),
      bcc: cleanEmailList(bcc),
      replyTo,
      subject,
      html,
      attachments,
      ...(messageId ? { messageId } : {}),
      ...(inReplyTo ? { inReplyTo } : {}),
      ...(references ? { references } : {}),
    });

    console.log(`Email sent to: ${to}`);
  } catch (error) {
    console.error("Email error:", error);
  }
};

import { EmailPasswordChanged, EmailVerificationCode } from "./EmailTemplates.js";

export const sendPasswordChangedEmail = async ({ user, maskedPassword }) => {
  const htmlContent = EmailPasswordChanged(user, maskedPassword);

  await sendEmail({
    to: user.email,
    subject: "Password Successfully Changed",
    html: htmlContent,
  });
};

export const sendVerificationCodeEmail = async ({ user, code }) => {
  const htmlContent = EmailVerificationCode(user, code);

  await sendEmail({
    to: user.email,
    subject: "Password Reset Verification Code",
    html: htmlContent,
  });
};

