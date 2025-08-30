import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { AuthService, User } from '../../services/auth.service';

interface PayItem {
  description: string;
  amount: number;
}

interface Payslip {
  id: string;
  month: string;
  year: number;
  earnings: PayItem[];
  deductions: PayItem[];
  netPay: number;
}

@Component({
  selector: 'app-payslip',
  imports: [CommonModule, FormsModule],
  templateUrl: './payslip.component.html',
  styleUrl: './payslip.component.css'
})
export class PayslipComponent implements OnInit {
  currentUser: User | null = null;
  selectedMonth = '';
  selectedYear = '';
  selectedPayslip: Payslip | null = null;

  months = [
    { label: 'January', value: 'January' },
    { label: 'February', value: 'February' },
    { label: 'March', value: 'March' },
    { label: 'April', value: 'April' },
    { label: 'May', value: 'May' },
    { label: 'June', value: 'June' },
    { label: 'July', value: 'July' },
    { label: 'August', value: 'August' },
    { label: 'September', value: 'September' },
    { label: 'October', value: 'October' },
    { label: 'November', value: 'November' },
    { label: 'December', value: 'December' }
  ];

  years = [2025, 2024, 2023, 2022];

  payslipHistory: Payslip[] = [
    {
      id: '1',
      month: 'January',
      year: 2025,
      earnings: [
        { description: 'Basic Salary', amount: 5000 },
        { description: 'HRA', amount: 1500 },
        { description: 'Performance Bonus', amount: 800 },
        { description: 'Transport Allowance', amount: 300 }
      ],
      deductions: [
        { description: 'Income Tax', amount: 750 },
        { description: 'Health Insurance', amount: 200 },
        { description: 'Provident Fund', amount: 600 }
      ],
      netPay: 6050
    },
    {
      id: '2',
      month: 'December',
      year: 2024,
      earnings: [
        { description: 'Basic Salary', amount: 5000 },
        { description: 'HRA', amount: 1500 },
        { description: 'Year End Bonus', amount: 2000 },
        { description: 'Transport Allowance', amount: 300 }
      ],
      deductions: [
        { description: 'Income Tax', amount: 880 },
        { description: 'Health Insurance', amount: 200 },
        { description: 'Provident Fund', amount: 600 }
      ],
      netPay: 7120
    }
  ];

  constructor(private authService: AuthService) {}

  ngOnInit(): void {
    this.authService.currentUser$.subscribe(user => {
      this.currentUser = user;
    });
  }

  loadPayslip(): void {
    if (this.selectedMonth && this.selectedYear) {
      this.selectedPayslip = this.payslipHistory.find(
        p => p.month === this.selectedMonth && p.year === parseInt(this.selectedYear)
      ) || null;
    }
  }

  selectPayslip(payslip: Payslip): void {
    this.selectedPayslip = payslip;
    this.selectedMonth = payslip.month;
    this.selectedYear = payslip.year.toString();
  }

  getTotalEarnings(): number {
    return this.selectedPayslip?.earnings.reduce((sum, item) => sum + item.amount, 0) || 0;
  }

  getTotalDeductions(): number {
    return this.selectedPayslip?.deductions.reduce((sum, item) => sum + item.amount, 0) || 0;
  }

  getNetPay(): number {
    return this.getTotalEarnings() - this.getTotalDeductions();
  }

  getPayPeriod(): string {
    if (this.selectedMonth && this.selectedYear) {
      return `01 ${this.selectedMonth} ${this.selectedYear} - 31 ${this.selectedMonth} ${this.selectedYear}`;
    }
    return '';
  }

  downloadPDF(): void {
    alert('PDF download functionality would be implemented here. Payslip downloaded!');
  }

  printPayslip(): void {
    window.print();
  }

  emailPayslip(): void {
    const email = this.currentUser?.email || '';
    alert(`Payslip emailed to ${email}. Email functionality would be implemented here.`);
  }
}
