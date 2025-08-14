from rest_framework import serializers

from item.serializers import FoodSerializer
from .models import Cart, CartItem, Order

class CartItemSerializer(serializers.ModelSerializer):
    food = FoodSerializer(read_only=True)

    class Meta:
        model = CartItem
        fields = ('id', 'food', 'quantity', 'total_price', 'cart_no')
        extra_kwargs = {
            'food': {'read_only': True},
            'id': {'read_only': True},
            'total_price': {'read_only': True},
        }

class CartSerializer(serializers.ModelSerializer):
    cart_item = CartItemSerializer(many=True, read_only=True)
    grand_total = serializers.ReadOnlyField()

    class Meta:
        model = Cart
        fields = ('id', 'cart_user', 'grand_total', 'ordered', 'cart_item')
        extra_kwargs = {
            'cart_user': {'read_only': True},
            'id': {'read_only': True},
        }

    def create(self, validated_data):
        request = self.context.get('request')
        if request and hasattr(request, 'user'):
            validated_data['cart_user'] = request.user
        return super().create(validated_data)

# class Order(models.Model):
#     cart= models.ForeignKey(Cart, on_delete=models.CASCADE)
#     transaction_code = models.CharField(max_length=100)
#     customer_name = models.CharField(max_length=100)
#     status = models.CharField(max_length=50)
#     total_price = models.DecimalField(max_digits=10, decimal_places=2)
#     discounted_price = models.DecimalField(max_digits=10, decimal_places=2)
#     date_time=models.DateTimeField(auto_now=True)

class OrderSerializer(serializers.ModelSerializer):
    cart = CartSerializer( read_only=True)

    class Meta:
        model = Order
        fields = ('id','total_price','discounted_price' ,'cart', 'transaction_code', 'customer_name', 'status','date_time')
        extra_kwargs = { 
            'cart': {'read_only': True},
            'id': {'read_only': True},
            }
        