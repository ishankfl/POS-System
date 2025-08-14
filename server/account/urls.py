from django.urls import path
from .views import Login, Logout, AddStaff, HomeView, UpdateStaff, ViewProfile, ChangePassword

urlpatterns = [
    path('login/', Login.as_view()),
    path('logout/', Logout.as_view()),
    path('register/', AddStaff.as_view()),
    path('home/', HomeView.as_view()),
    path('view_profile/', ViewProfile.as_view()),
    path('update_profile/', UpdateStaff.as_view()),
    path('change_password/', ChangePassword.as_view()),

]