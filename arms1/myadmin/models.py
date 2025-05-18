from django.db import models
from datetime import datetime
import datetime

# Create your models here.
class state(models.Model):
     state_name=models.CharField(max_length=50)
     def __str__(self) -> str:
         return self.state_name

class city(models.Model):
     city_name=models.CharField(max_length=50)
     state=models.ForeignKey(state,on_delete=models.CASCADE,null=True,blank=True,default='')
     def __str__(self) -> str:
         return self.city_name
     
class ad_agency(models.Model):
    agency_name=models.CharField(max_length=50)
    email=models.CharField(max_length=100)
    contact=models.CharField(max_length=10)
    address=models.TextField()
    e_year=models.DateField(default="")
    staff_member=models.IntegerField()
    image=models.FileField(upload_to="agencies/",max_length=250,null=True,default=None)
    owner_name=models.CharField(max_length=50)
    gst_no=models.CharField(max_length=50)
    reg_no=models.CharField(max_length=50)
    reg_date=models.DateField(default="")
    password=models.CharField(max_length=255)

    def __str__(self) -> str:
         return self.agency_name

class customer(models.Model):
    firstname=models.CharField(max_length=50)
    lastname=models.CharField(max_length=50)
    email=models.EmailField(max_length=60)
    phone=models.CharField(max_length=10)
    address1=models.TextField()
    address2=models.TextField()
    city=models.CharField(max_length=40)
    state=models.CharField(max_length=40)
    zipcode=models.CharField(max_length=6)
    password=models.CharField(max_length=255)
    is_created=models.DateTimeField(default=datetime.datetime.today)

    def __str__(self) -> str:
         return f'{self.firstname} {self.lastname}'

class ad_category(models.Model):
    category_name=models.CharField(max_length=50)

    def __str__(self) -> str:
        return self.category_name
    
class customize_size(models.Model):
     size=models.CharField(max_length=10)
     price=models.IntegerField()
     agency=models.ForeignKey(ad_agency,on_delete=models.CASCADE,null=True,blank=True,default='')

class feedback(models.Model):
    message=models.TextField()
    rating=models.IntegerField()
    feedback_date=models.DateTimeField(default=datetime.datetime.today)
    user_id=models.ForeignKey(customer,on_delete=models.CASCADE,default='',blank=True,null=True)

class inquiry(models.Model):
    name=models.CharField(max_length=50)
    email=models.EmailField(max_length=60)
    contact=models.CharField(max_length=10)
    message=models.TextField()
    inquiry_date=models.DateTimeField(default=datetime.datetime.today)
    User_object=models.ForeignKey(customer,on_delete=models.CASCADE,default='',blank=True,null=True)

class Order(models.Model):
    size = models.CharField(max_length=100)
    page_no = models.IntegerField()
    mode = models.CharField(max_length=100)
    publish_date = models.DateField()
    date = models.DateField(default=datetime.datetime.today)
    subject = models.CharField(max_length=100)
    description = models.TextField()
    image = models.CharField(max_length=255)
    price = models.DecimalField(max_digits=9, decimal_places=2)
    customers = models.ForeignKey(customer, on_delete=models.CASCADE, default=None)
    ad_agency = models.ForeignKey(ad_agency, on_delete=models.CASCADE, default=None)
    is_canceled = models.BooleanField(default=False)
    cancel_reason = models.TextField(blank=True, default='')
