from django.contrib import admin
from .models import Donor, DonationHistory


@admin.register(Donor)
class DonorAdmin(admin.ModelAdmin):
    list_display = ('user', 'blood_group', 'city', 'availability', 'donation_count')
    list_filter = ('availability', 'blood_group', 'city')
    search_fields = ('user__name', 'user__email')
    fieldsets = (
        ('User Info', {'fields': ('user',)}),
        ('Blood Info', {'fields': ('blood_group', 'city')}),
        ('Health', {'fields': ('age', 'weight', 'health_status')}),
        ('Availability', {'fields': ('availability', 'last_donation_date')}),
        ('Statistics', {'fields': ('donation_count',)}),
    )


@admin.register(DonationHistory)
class DonationHistoryAdmin(admin.ModelAdmin):
    list_display = ('donor', 'blood_bank', 'blood_group', 'donation_date', 'donation_quantity')
    list_filter = ('donation_date', 'blood_group', 'blood_bank')
    search_fields = ('donor__user__name', 'donor__user__email', 'blood_bank__blood_bank_name')
    fieldsets = (
        ('Donation Info', {'fields': ('donor', 'blood_bank', 'blood_group')}),
        ('Details', {'fields': ('donation_date', 'donation_quantity', 'donation_type')}),
    )
    readonly_fields = ('donation_date',)
