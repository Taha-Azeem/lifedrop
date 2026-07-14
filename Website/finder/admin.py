from django.contrib import admin
from .models import Finder, BloodRequest


@admin.register(Finder)
class FinderAdmin(admin.ModelAdmin):
    list_display = ('user', 'emergency_contact_name', 'emergency_contact_phone')
    search_fields = ('user__name', 'user__email', 'emergency_contact_name')
    fieldsets = (
        ('User Info', {'fields': ('user',)}),
        ('Emergency Contact', {'fields': ('emergency_contact_name', 'emergency_contact_phone')}),
        ('Request Info', {'fields': ('purpose_of_request',)}),
        ('Registration', {'fields': ('registration_date',)}),
    )
    readonly_fields = ('registration_date',)


@admin.register(BloodRequest)
class BloodRequestAdmin(admin.ModelAdmin):
    list_display = ('request_id', 'finder', 'blood_group', 'city', 'urgency_level', 'status', 'request_date')
    list_filter = ('status', 'urgency_level', 'request_date', 'city')
    search_fields = ('finder__user__name', 'finder__user__email', 'message')
    fieldsets = (
        ('Request Info', {'fields': ('finder', 'blood_group', 'city')}),
        ('Status', {'fields': ('status', 'urgency_level')}),
        ('Admin', {'fields': ('admin',)}),
        ('Details', {'fields': ('message', 'request_date')}),
    )
    readonly_fields = ('request_date',)
