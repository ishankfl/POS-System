import pyotp # type: ignore
import smtplib
import traceback
from django.core.mail import send_mail

from server import settings

def send_otp():
    """
    Generates otp and returns the otp and the otp secret to decipher the otp 
    
    """
    totp= pyotp.TOTP(pyotp.random_base32(), interval= 600)
    otp = totp.now()
    print(otp)
    return otp, totp.secret


def send_email(recipient_list, message, subject):
    """
    Sends customized email and returns string 'success' or 'unsuccess'

    """
    message= f"Hello there,\nThank you for joining SeroPhero.\n{message}\nFrom The SeroPhero Family 2024"
    from_email = settings.EMAIL_HOST_USER
    password = settings.EMAIL_HOST_PASSWORD

    smtp_server = smtplib.SMTP("smtp.gmail.com", 587)
    smtp_server.ehlo()  # setting the ESMTP protocol
    smtp_server.starttls()  # setting up to TLS connection
    smtp_server.ehlo()  # calling the ehlo() again as encryption happens on calling startttls()

    try:
        smtp_server.login(from_email, password)  # logging into out email id
        send_mail(subject, message, from_email, recipient_list)
        smtp_server.quit()  # terminating the server
        print('SUCCESS EMAIL SEND')
        return "success"
    
    except Exception as e:
        traceback.print_exc()
        return "unsuccess"