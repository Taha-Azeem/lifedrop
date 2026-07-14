from django.contrib import admin
from .models import Admin, User, City, BloodGroup, DonorDisease, DonorAllergy, DonorChronicCondition


@admin.register(Admin)
class AdminAdmin(admin.ModelAdmin):
    list_display = ('admin_id', 'name', 'email', 'role', 'registration_date')
    list_filter = ('role', 'registration_date')
    search_fields = ('name', 'email')
    fieldsets = (
        ('Basic Info', {'fields': ('name', 'email', 'phone')}),
        ('Security', {'fields': ('password', 'role')}),
        ('Timestamps', {'fields': ('registration_date', 'last_login')}),
    )


@admin.register(User)
class UserAdmin(admin.ModelAdmin):
    list_display = ('name', 'email', 'role', 'phone', 'registration_date')
    list_filter = ('role', 'registration_date')
    search_fields = ('name', 'email', 'phone')
    fieldsets = (
        ('Account Info', {'fields': ('name', 'email', 'password')}),
        ('Personal Info', {'fields': ('gender', 'date_of_birth', 'phone')}),
        ('Address', {'fields': ('address',)}),
        ('Profile', {'fields': ('profile_picture', 'role')}),
        ('Timestamps', {'fields': ('registration_date',)}),
    )


@admin.register(City)
class CityAdmin(admin.ModelAdmin):
    list_display = ('city_name', 'state', 'country', 'postal_code')
    list_filter = ('country', 'state')
    search_fields = ('city_name',)


@admin.register(BloodGroup)
class BloodGroupAdmin(admin.ModelAdmin):
    list_display = ('blood_group_name', 'rh_factor')
    ordering = ('blood_group_name', 'rh_factor')


@admin.register(DonorDisease)
class DonorDiseaseAdmin(admin.ModelAdmin):
    list_display = ('donor', 'disease_name')
    list_filter = ('disease_name',)
    search_fields = ('disease_name', 'donor__user__name', 'donor__user__email')


@admin.register(DonorAllergy)
class DonorAllergyAdmin(admin.ModelAdmin):
    list_display = ('donor', 'allergy_name')
    list_filter = ('allergy_name',)
    search_fields = ('allergy_name', 'donor__user__name', 'donor__user__email')


@admin.register(DonorChronicCondition)
class DonorChronicConditionAdmin(admin.ModelAdmin):
    list_display = ('donor', 'condition_name')
    list_filter = ('condition_name',)
    search_fields = ('condition_name', 'donor__user__name', 'donor__user__email')
