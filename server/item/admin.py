from django.contrib import admin
from .models import Category, Food

@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ('name', 'created_by')
    search_fields = ('name', 'created_by__email')
    list_filter = ('created_by',)

@admin.register(Food)
class FoodAdmin(admin.ModelAdmin):
    list_display = ('name', 'price', 'category', 'is_vegeterian', 'created_by')
    search_fields = ('name', 'category__name', 'created_by__email')
    list_filter = ('category', 'is_vegeterian', 'created_by')
