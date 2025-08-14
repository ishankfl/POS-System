from django.db import models
from account.models import User


def food_image_path(instance, filename):
    """
    funtion to save the food image through name in media file

    """
    name = instance.name
    filename = str(filename).split('.')[-1]
    return f'food_images/{name}.{filename}'

class Category(models.Model):
    """
    Category model that has the information of category items.
    Atttributes: name, description, created_by (admin email)

    """
    name = models.CharField(max_length=255, unique=True, null=False, blank=False) 
    description = models.TextField()
    created_by = models.ForeignKey(User, on_delete=models.CASCADE)


    def __str__(self):
        return f"{self.name}"

class Food(models.Model):
    """
    Food model that has the information of food items.
    Atttributes: name, description, image, price, category (FK), is_vegeterian,  created_by (admin email)

    """
    name = models.CharField(max_length=255, unique=True, null=False, blank=False) 
    description = models.TextField()
    image = models.ImageField(upload_to= food_image_path, null= True, blank= True)
    price = models.IntegerField()
    category = models.ForeignKey(Category, related_name= "category", on_delete= models.CASCADE )
    is_vegeterian = models.BooleanField("veg item", default= True)
    created_by = models.ForeignKey(User, related_name= 'food_user', on_delete = models.CASCADE)
    # Field name `is_available` is not valid for model `Food` in `item.serializers.FoodSerializer`.
    is_available = models.BooleanField('is available', default=True)

    def __str__(self):
        return f"{self.name}"
    



