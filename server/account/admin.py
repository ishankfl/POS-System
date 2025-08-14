from django.contrib import admin
from .models import MobileToken, User


class UserAdmin(admin.ModelAdmin):
    """
    Custom admin configuration for the User model.
    This class customizes how the User model is displayed and managed in the Django admin interface.

    """
    list_display = ('id','username', 'email')
    search_fields = ('username', 'email')
    list_filter = ('is_active', 'is_superuser', 'is_staff')

    fieldsets = [
        ('Personal information', {'fields': ['first_name', 'last_name', 'email', 'address']}),
        ('Account information', {'fields': ['username', 'password', "phone_no", "date_joined"]}),
        ('User choice information', {'fields': ['is_active', 'is_superuser', 'is_staff']}),
        ('Groups and Permissions', {'fields': ['groups', 'user_permissions']})
    ]


class MobileTokenAdmin(admin.ModelAdmin):
    """
    Custom admin configuration for the MobileTokens model.

    """
    list_display= ('phone_key', 'device_name', 'user', 'is_logged_in')


admin.site.register(User, UserAdmin)
admin.site.register(MobileToken, MobileTokenAdmin)