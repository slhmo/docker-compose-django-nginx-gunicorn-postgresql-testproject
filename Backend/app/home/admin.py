from django.contrib import admin
from home.models import TemporaryModel

# Register your models here.

@admin.register(TemporaryModel)
class TemporaryModelAdmin(admin.ModelAdmin):
    pass
