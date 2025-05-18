from django.db import models
from myadmin.models import *

# Create your models here.


class adtype(models.Model):
    title=models.CharField(max_length=50)
    description=models.TextField()
    size=models.CharField(max_length=10,default='')
    price=models.IntegerField()
    adpage=models.IntegerField()
    logo=models.CharField(max_length=255,default=None)
    mode=models.CharField(max_length=20,default=None)
    category=models.ForeignKey(ad_category,on_delete=models.CASCADE,null=True,default='',blank=True)
    agency_id=models.ForeignKey(ad_agency,on_delete=models.CASCADE,null=True,default='',blank=True)