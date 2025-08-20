from django.shortcuts import render
from django.http import HttpResponse
import socket

# Create your views here.

def test(request) :
    return render(request, 'home/test/test.html', context={'name': socket.gethostname()})