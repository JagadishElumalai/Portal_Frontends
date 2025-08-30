import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterModule } from '@angular/router';
import { AuthService, User } from '../../services/auth.service';

interface Activity {
  title: string;
  date: Date;
  status: string;
}

interface Event {
  title: string;
  description: string;
  date: Date;
}

@Component({
  selector: 'app-dashboard',
  imports: [CommonModule, RouterModule],
  templateUrl: './dashboard.component.html',
  styleUrl: './dashboard.component.css'
})
export class DashboardComponent implements OnInit {
  currentUser: User | null = null;
  leaveBalance = 22;
  pendingRequests = 2;
  lastPayslipMonth = 'January 2025';
  attendancePercentage = 94;

  recentActivities: Activity[] = [
    { title: 'Leave request submitted', date: new Date(2025, 0, 28), status: 'Pending' },
    { title: 'Payslip downloaded', date: new Date(2025, 0, 25), status: 'Completed' },
    { title: 'Profile updated', date: new Date(2025, 0, 20), status: 'Completed' }
  ];

  upcomingEvents: Event[] = [
    { 
      title: 'Team Meeting', 
      description: 'Weekly standup meeting', 
      date: new Date(2025, 1, 3) 
    },
    { 
      title: 'Performance Review', 
      description: 'Annual performance evaluation', 
      date: new Date(2025, 1, 15) 
    }
  ];

  constructor(private authService: AuthService) {}

  ngOnInit(): void {
    this.authService.currentUser$.subscribe(user => {
      this.currentUser = user;
    });
  }
}
