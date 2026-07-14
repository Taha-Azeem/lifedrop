from django.contrib import admin
from .models import BloodBank, BloodStock


@admin.register(BloodBank)
class BloodBankAdmin(admin.ModelAdmin):
    list_display = ('blood_bank_name', 'city', 'manager_name', 'contact_number', 'registration_date')
    list_filter = ('city', 'registration_date')
    search_fields = ('blood_bank_name', 'email', 'manager_name')
    fieldsets = (
        ('Basic Info', {'fields': ('blood_bank_name', 'manager_name')}),
        ('Location', {'fields': ('city', 'address')}),
        ('Contact', {'fields': ('contact_number', 'email')}),
        ('Operations', {'fields': ('opening_hours', 'blood_storage_capacity')}),
        ('Admin', {'fields': ('admin',)}),
        ('Registration', {'fields': ('registration_date',)}),
    )
    readonly_fields = ('registration_date',)


@admin.register(BloodStock)
class BloodStockAdmin(admin.ModelAdmin):
    list_display = ('blood_bank', 'blood_group', 'quantity', 'expiration_date', 'last_updated_date')
    list_filter = ('blood_bank', 'blood_group', 'last_updated_date')
    search_fields = ('blood_bank__blood_bank_name',)
    fieldsets = (
        ('Blood Bank', {'fields': ('blood_bank',)}),
        ('Blood Group', {'fields': ('blood_group',)}),
        ('Quantity', {'fields': ('quantity',)}),
        ('Dates', {'fields': ('expiration_date', 'last_updated_date')}),
        ('Admin', {'fields': ('admin',)}),
    )
    readonly_fields = ('last_updated_date',)
