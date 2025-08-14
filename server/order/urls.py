from django.urls import path
# from .views import 
from .views import *
urlpatterns = [
    path('cartitem/', CartItemView.as_view()),
    path('cart/', CartView.as_view()),
    path('makeorder/', MakeOrderView.as_view()),
    path('orderview/', OrderView.as_view()),
    path('totalsold/', TotalSoldPerFoodView.as_view()),
    path('lastsevendays/', DailyTotalSoldLastWeekView.as_view()),
    path('home/', HomeView.as_view()),

    # path('cartitem/<int:pk>/', CartItemDetailView.as_view()),
]