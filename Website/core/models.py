from django.db import models
from django.contrib.auth.models import AbstractUser
from django.core.validators import RegexValidator


class Admin(models.Model):
    admin_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=100)
    email = models.EmailField(unique=True)
    password = models.CharField(max_length=255)
    phone = models.CharField(max_length=20, blank=True, null=True)
    role = models.CharField(max_length=50)
    registration_date = models.DateField(auto_now_add=True, null=True)
    last_login = models.DateTimeField(null=True, blank=True)

    class Meta:
        db_table = 'Admin'
        verbose_name = 'Admin'
        verbose_name_plural = 'Admins'

    def __str__(self):
        return f"{self.name} ({self.email})"


class User(AbstractUser):
    username = None
    first_name = None
    last_name = None
    date_joined = None
    is_superuser = None
    is_staff = None

    # Keep last_login as a real nullable field so Django session updates don't fail
    last_login = models.DateTimeField(null=True, blank=True, db_column='last_login')
    
    @property
    def is_active(self):
        return True

    groups = None
    user_permissions = None

    user_id = models.AutoField(primary_key=True)
    admin_id = models.ForeignKey(Admin, on_delete=models.CASCADE, db_column='admin_id')
    name = models.CharField(max_length=100)
    email = models.EmailField(unique=True)
    phone = models.CharField(max_length=20, blank=True, null=True)
    gender = models.CharField(
        max_length=10,
        choices=[('M', 'Male'), ('F', 'Female'), ('O', 'Other')],
        null=True,
        blank=True
    )
    date_of_birth = models.DateField(null=True, blank=True)
    address = models.CharField(max_length=255, blank=True, null=True)
    role = models.CharField(
        max_length=10,
        choices=[('admin', 'Admin'), ('donor', 'Donor'), ('finder', 'Finder')],
        default='donor'
    )
    profile_picture = models.CharField(max_length=255, blank=True, null=True)
    registration_date = models.DateField(auto_now_add=True, null=True)

    class Meta:
        db_table = 'User'
        verbose_name = 'User'
        verbose_name_plural = 'Users'

    USERNAME_FIELD = 'email'
    REQUIRED_FIELDS = ['name']

    def get_full_name(self):
        return self.name

    def get_short_name(self):
        return self.name

    def __str__(self):
        return f"{self.name} ({self.email})"


class City(models.Model):
    city_id = models.AutoField(primary_key=True)
    city_name = models.CharField(max_length=100)
    state = models.CharField(max_length=100, blank=True, null=True)
    country = models.CharField(max_length=100, blank=True, null=True)
    postal_code = models.CharField(max_length=20, blank=True, null=True)

    class Meta:
        db_table = 'City'
        verbose_name = 'City'
        verbose_name_plural = 'Cities'

    def __str__(self):
        return self.city_name


class BloodGroup(models.Model):
    BLOOD_GROUP_CHOICES = [
        ('A+', 'A+'),
        ('A-', 'A-'),
        ('B+', 'B+'),
        ('B-', 'B-'),
        ('O+', 'O+'),
        ('O-', 'O-'),
        ('AB+', 'AB+'),
        ('AB-', 'AB-'),
    ]
    RH_FACTOR_CHOICES = [('+', '+'), ('-', '-')]

    blood_group_id = models.AutoField(primary_key=True)
    blood_group_name = models.CharField(max_length=5, choices=BLOOD_GROUP_CHOICES)
    rh_factor = models.CharField(max_length=1, choices=RH_FACTOR_CHOICES)

    class Meta:
        db_table = 'Blood_Group'
        verbose_name = 'Blood Group'
        verbose_name_plural = 'Blood Groups'
        unique_together = ('blood_group_name', 'rh_factor')

    def __str__(self):
        return self.blood_group_name


class DonorDisease(models.Model):
    donor_disease_id = models.AutoField(primary_key=True)
    donor = models.ForeignKey('donor.Donor', on_delete=models.CASCADE, related_name='diseases')
    disease_name = models.CharField(max_length=150)

    class Meta:
        db_table = 'Donor_Diseases'
        verbose_name = 'Donor Disease'
        verbose_name_plural = 'Donor Diseases'

    def __str__(self):
        return f"{self.donor} - {self.disease_name}"


class DonorAllergy(models.Model):
    donor_allergy_id = models.AutoField(primary_key=True)
    donor = models.ForeignKey('donor.Donor', on_delete=models.CASCADE, related_name='allergies')
    allergy_name = models.CharField(max_length=150)

    class Meta:
        db_table = 'Donor_Allergies'
        verbose_name = 'Donor Allergy'
        verbose_name_plural = 'Donor Allergies'

    def __str__(self):
        return f"{self.donor} - {self.allergy_name}"


class DonorChronicCondition(models.Model):
    donor_chronic_id = models.AutoField(primary_key=True)
    donor = models.ForeignKey('donor.Donor', on_delete=models.CASCADE, related_name='chronic_conditions')
    condition_name = models.CharField(max_length=150)

    class Meta:
        db_table = 'Donor_Chronic_Conditions'
        verbose_name = 'Donor Chronic Condition'
        verbose_name_plural = 'Donor Chronic Conditions'

    def __str__(self):
        return f"{self.donor} - {self.condition_name}"
