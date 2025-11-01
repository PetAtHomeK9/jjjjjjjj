from django.shortcuts import render, redirect
from django.contrib.auth import login
from .forms import SignUpForm
from django.conf import settings
import os


def index(request):
    return render(request, 'index.html')


def dashboard(request):
    return render(request, 'dashboard.html')


def payment(request):
    return render(request, 'payment.html')


def final(request):
    return render(request, 'final.html')


def signup(request):
    if request.method == 'POST':
        form = SignUpForm(request.POST)
        if form.is_valid():
            user = form.save()
            # login the user
            login(request, user)
            return redirect('dashboard')
    else:
        form = SignUpForm()
    return render(request, 'signup.html', {'form': form})


def images(request):
    """List files in assets/img for debugging and selection."""
    img_dir = os.path.join(settings.BASE_DIR, 'assets', 'img')
    files = []
    try:
        if os.path.isdir(img_dir):
            files = sorted([f for f in os.listdir(img_dir) if os.path.isfile(os.path.join(img_dir, f))])
    except Exception:
        files = []
    return render(request, 'images.html', {'files': files})
