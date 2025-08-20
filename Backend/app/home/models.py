from django.db import models

# Create your models here.

class TemporaryModel(models.Model):
    name = models.CharField(default='default name!')

    