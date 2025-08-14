from django.urls import path

from item import views 
# from .views import 

urlpatterns = [
    path('addfood/', views.AddFood.as_view()),
    path('deletefood/', views.DeleteFood.as_view()),
    path('updatefood/', views.UpdateFood.as_view()),
    path('viewfood/', views.ViewFood.as_view()),
    
    # category urls
    path('addcategory/', views.AddCategory.as_view()),
    path('deletecategory/', views.DeleteCategory.as_view()),
    path('updatecategory/', views.UpdateCategory.as_view()),
    path('viewcategory/', views.ViewCategory.as_view()),

]