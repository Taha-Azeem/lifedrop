from django.db import models
from django.utils import timezone


class Donor(models.Model):
    AVAILABILITY_CHOICES = [('yes', 'Yes'), ('no', 'No')]

    donor_id = models.AutoField(primary_key=True)
    user = models.OneToOneField('core.User', on_delete=models.CASCADE, related_name='donor_profile')
    blood_group = models.ForeignKey('core.BloodGroup', on_delete=models.PROTECT)
    city = models.ForeignKey('core.City', on_delete=models.PROTECT)
    availability = models.CharField(max_length=3, choices=AVAILABILITY_CHOICES)
    last_donation_date = models.DateField(null=True, blank=True)
    weight = models.DecimalField(max_digits=5, decimal_places=2, null=True, blank=True)
    age = models.IntegerField(null=True, blank=True)
    health_status = models.CharField(max_length=100, blank=True, null=True)
    donation_count = models.IntegerField(default=0)

    class Meta:
        db_table = 'Donor'
        verbose_name = 'Donor'
        verbose_name_plural = 'Donors'

    def __str__(self):
        return f"{self.user.get_full_name()} - {self.blood_group}"


class DonationHistory(models.Model):
    donation_id = models.AutoField(primary_key=True)
    donor = models.ForeignKey(Donor, on_delete=models.CASCADE, related_name='donations')
    blood_bank = models.ForeignKey('blood_bank.BloodBank', on_delete=models.PROTECT)
    blood_group = models.ForeignKey('core.BloodGroup', on_delete=models.PROTECT)
    donation_date = models.DateField(auto_now_add=True)
    donation_quantity = models.IntegerField(null=True, blank=True)  # in ml
    donation_type = models.CharField(max_length=100, blank=True, null=True)

    class Meta:
        db_table = 'Donation_History'
        verbose_name = 'Donation History'
        verbose_name_plural = 'Donation Histories'
        ordering = ['-donation_date']

    def __str__(self):
        return f"{self.donor} - {self.donation_date}"
