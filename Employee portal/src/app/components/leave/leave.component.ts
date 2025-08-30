import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

interface LeaveRequest {
  id: string;
  type: string;
  startDate: Date;
  endDate: Date;
  days: number;
  reason: string;
  status: string;
  submittedDate: Date;
}

@Component({
  selector: 'app-leave',
  imports: [CommonModule, FormsModule],
  templateUrl: './leave.component.html',
  styleUrl: './leave.component.css'
})
export class LeaveComponent implements OnInit {
  totalLeave = 30;
  usedLeave = 8;
  remainingLeave = 22;
  
  showRequestForm = false;
  filterStatus = '';
  filterType = '';
  sortBy = 'date';
  
  newRequest = {
    type: '',
    startDate: '',
    endDate: '',
    days: 1,
    reason: ''
  };

  leaveHistory: LeaveRequest[] = [
    {
      id: '1',
      type: 'vacation',
      startDate: new Date(2025, 0, 15),
      endDate: new Date(2025, 0, 19),
      days: 5,
      reason: 'Family vacation',
      status: 'approved',
      submittedDate: new Date(2025, 0, 1)
    },
    {
      id: '2',
      type: 'sick',
      startDate: new Date(2025, 0, 25),
      endDate: new Date(2025, 0, 26),
      days: 2,
      reason: 'Medical appointment',
      status: 'pending',
      submittedDate: new Date(2025, 0, 24)
    },
    {
      id: '3',
      type: 'personal',
      startDate: new Date(2024, 11, 20),
      endDate: new Date(2024, 11, 20),
      days: 1,
      reason: 'Personal matters',
      status: 'approved',
      submittedDate: new Date(2024, 11, 15)
    }
  ];

  filteredLeaveHistory: LeaveRequest[] = [];

  ngOnInit(): void {
    this.filteredLeaveHistory = [...this.leaveHistory];
    this.applySort();
  }

  submitLeaveRequest(): void {
    const request: LeaveRequest = {
      id: Date.now().toString(),
      type: this.newRequest.type,
      startDate: new Date(this.newRequest.startDate),
      endDate: new Date(this.newRequest.endDate),
      days: this.newRequest.days,
      reason: this.newRequest.reason,
      status: 'pending',
      submittedDate: new Date()
    };

    this.leaveHistory.unshift(request);
    this.applyFilters();
    this.cancelRequest();
    alert('Leave request submitted successfully!');
  }

  cancelRequest(): void {
    this.showRequestForm = false;
    this.newRequest = {
      type: '',
      startDate: '',
      endDate: '',
      days: 1,
      reason: ''
    };
  }

  applyFilters(): void {
    this.filteredLeaveHistory = this.leaveHistory.filter(leave => {
      const statusMatch = !this.filterStatus || leave.status === this.filterStatus;
      const typeMatch = !this.filterType || leave.type === this.filterType;
      return statusMatch && typeMatch;
    });
    this.applySort();
  }

  applySort(): void {
    this.filteredLeaveHistory.sort((a, b) => {
      switch (this.sortBy) {
        case 'date':
          return b.startDate.getTime() - a.startDate.getTime();
        case 'type':
          return a.type.localeCompare(b.type);
        case 'status':
          return a.status.localeCompare(b.status);
        case 'days':
          return b.days - a.days;
        default:
          return 0;
      }
    });
  }
}
