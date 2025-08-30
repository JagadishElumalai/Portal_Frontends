import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { AuthService, User } from '../../services/auth.service';

@Component({
  selector: 'app-profile',
  imports: [CommonModule, FormsModule],
  templateUrl: './profile.component.html',
  styleUrl: './profile.component.css'
})
export class ProfileComponent implements OnInit {
  currentUser: User | null = null;
  editMode = false;
  
  profileData = {
    name: '',
    email: '',
    phone: '+1-555-0123',
    address: '123 Main St, City, State'
  };

  constructor(private authService: AuthService) {}

  ngOnInit(): void {
    this.authService.currentUser$.subscribe(user => {
      this.currentUser = user;
      if (user) {
        this.profileData = {
          name: user.name,
          email: user.email,
          phone: '+1-555-0123',
          address: '123 Main St, City, State'
        };
      }
    });
  }

  saveProfile(): void {
    if (this.currentUser) {
      console.log('Profile updated:', this.profileData);
      alert('Profile updated successfully!');
      this.editMode = false;
    }
  }
}
