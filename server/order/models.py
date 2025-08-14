from django.db import models
from account.models import User
from item.models import Food
import uuid

class Cart(models.Model):
    """
    Cart model that has the information of a cart of user.
    Attributes: cart_user (FK), grand_total, ordered (boolean)
    """
    cart_user = models.ForeignKey(User, related_name='cart_user', on_delete=models.CASCADE)
    grand_total = models.IntegerField(default=0)
    ordered = models.BooleanField(default=False)
    date_time = models.DateTimeField(auto_now=True)


    def __str__(self):
        return f"Cart {self.id} - {self.cart_user.username}"


class CartItem(models.Model):
    """
    CartItem model that has the information of individual items in a cart along with their quantity.
    Attributes: food (FK from food model), quantity, total price (food price * quantity), cart_no (FK)
    """
    # created_by = models.Fore/ignKey(Food, related_name='food', on_delete=models.CASCADE)
    quantity = models.IntegerField(default=0)
    total_price = models.IntegerField(default=0)
    cart_no = models.ForeignKey(Cart, related_name='cart_item', on_delete=models.CASCADE)
    food = models.ForeignKey(Food, related_name='food_cart', on_delete=models.CASCADE)
    date_time=models.DateTimeField(auto_now=True)


    def save(self, *args, **kwargs):
        # Calculate total price as the food's price multiplied by the quantity
        self.total_price = self.food.price * self.quantity
        super().save(*args, **kwargs)

    def __str__(self):
        return f"CartItem {self.id} - {self.food.name}"
    
class Order(models.Model):
    cart= models.ForeignKey(Cart, on_delete=models.CASCADE)
    transaction_code = models.CharField(max_length=100)
    customer_name = models.CharField(max_length=100)
    status = models.CharField(max_length=50)
    total_price = models.DecimalField(max_digits=10, decimal_places=2)
    discounted_price = models.DecimalField(max_digits=10, decimal_places=2)
    date_time=models.DateTimeField(auto_now=True)
