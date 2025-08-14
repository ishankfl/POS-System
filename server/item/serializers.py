from rest_framework import serializers
from item.models import Category, Food

class FoodSerializer(serializers.ModelSerializer):
    class Meta:
        model = Food
        fields = ('id', 'name', 'description', 'image', 'price', 'category', 'is_vegeterian', 'is_available', 'created_by')
        extra_kwargs = {
            'created_by': {'read_only': True},
            'id': {'read_only': True}
        }

    def create(self, validated_data):
        request = self.context.get('request')
        if request and hasattr(request, 'user'):
            validated_data['created_by'] = request.user
        return super().create(validated_data)
    
# class CategorySerializer(serializers.ModelSerializer):
#     class Meta:
#         model = Food
#         fields = ('name', 'description', 'image', 'price', 'category', 'is_vegeterian', 'is_available', 'created_by')
#         extra_kwargs = {
#             'created_by': {'read_only': True}
#         }

#     def create(self, validated_data):
#         request = self.context.get('request')
#         if request and hasattr(request, 'user'):
#             validated_data['created_by'] = request.user
#         return super().create(validated_data)

class CategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = Category
            # created_by = models.ForeignKey(User, on_delete=models.CASCADE)

        fields = ('id', 'name', 'description', 'created_by')
        extra_kwargs = {
            'created_by': {'read_only': True},
            'id': {'read_only': True}

        }

    def create(self, validated_data):
        request = self.context.get('request')
        if request and hasattr(request, 'user'):
            validated_data['created_by'] = request.user
        return super().create(validated_data)