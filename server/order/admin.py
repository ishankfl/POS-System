from django.contrib import admin
from .models import Cart, Order, CartItem

@admin.register(Cart)
class CartAdmin(admin.ModelAdmin):
    list_display = ('id', 'cart_user', 'grand_total', 'ordered','date_time')
    search_fields = ('cart_user__username',)
    list_filter = ('ordered',)

@admin.register(Order)
class OrderAdmin(admin.ModelAdmin):
    list_display = ('id', 'transaction_code', 'customer_name', 'status', 'total_price', 'discounted_price')
    search_fields = ('transaction_code', 'customer_name', 'customer_phone')
    list_filter = ('status',)

    def save_model(self, request, obj, form, change):
        if not change:  # Only run this for new instances
            if obj.cart_no and not obj.cart_no.pk:
                obj.cart_no.save()  # Ensure the cart is saved before saving the order
        super().save_model(request, obj, form, change)

@admin.register(CartItem)
class CartItemAdmin(admin.ModelAdmin):
    list_display = ('cart_no', 'food', 'quantity', 'total_price', 'date_time')
    search_fields = ('cart_no__id', 'food__name')
    list_filter = ('cart_no',)

    def save_model(self, request, obj, form, change):
        if not change:  # Only run this for new instances
            if obj.cart_no and not obj.cart_no.pk:
                obj.cart_no.save()  # Ensure the cart is saved before saving the cart item
        super().save_model(request, obj, form, change)
