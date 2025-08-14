from django.contrib.auth.models import AbstractUser, PermissionsMixin
from django.db import models


# Create your models here.

# def user_image_path(instance, filename):
#     """
#     funtion to save the user image through phonenumber in media file
#     Args:
#         phone_no (str): The phone number used to save the image.    
#     Returns:
#         str: The file path where the image is saved.
#     """
#     phone_no = instance.phone_no
#     filename = str(filename).split('.')[-1]
#     return f'user_images/{phone_no}.{filename}'


class User(AbstractUser, PermissionsMixin):
    """
    Custom User model that extends Django's AbstractUser and PermissionsMixin.
    Replaces the default username as the primary identifier with email.

    """
    email = models.EmailField(unique=True, null=False, blank=False) #replacing the django's base field to make email as primary identifier
    username = models.CharField(unique=True, null=True,blank=True,max_length=50)
    phone_no = models.CharField(max_length=15, unique=True, null= True, blank= True)
    address = models.CharField(max_length=255)
    # user_type=  models.CharField(max_length=10, choices=[('admin', 'admin'), ('staff', 'staff')])

    def __str__(self):
        return f"{self.email}"

class MobileToken(models.Model):
    """
    To save the mobile tokens of logged user to save the logged status
    """
    phone_key = models.CharField(max_length = 255)
    device_name = models.CharField(max_length = 255)
    user = models.ForeignKey(User, related_name = 'user', on_delete = models.CASCADE)
    is_logged_in = models.BooleanField( "logged in", default=True)