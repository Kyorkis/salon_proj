from django.contrib import admin
from .models import Service, Master

@admin.register(Service)
class ServiceAdmin(admin.ModelAdmin):
    list_display = ('name', 'price', 'comment')
    search_fields = ('name',)


@admin.register(Master)
class MasterAdmin(admin.ModelAdmin):
    list_display = ('last_name', 'first_name', 'phone', 'get_services')
    search_fields = ('last_name', 'first_name', 'phone')
    filter_horizontal = ('services',)  # ← красивый виджет выбора

    def get_services(self, obj):
        return ", ".join([s.name for s in obj.services.all()])
    get_services.short_description = "Услуги"

# Register your models here.
