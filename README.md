# 🏫 University Complaint Management System

A Flutter-based **University Complaint Management System (CMS)** designed to digitize the process of submitting, managing, assigning, tracking, and resolving university complaints.

The application provides role-based functionality for **Students, Administrators, and Maintenance Staff** and uses local storage for persistence.

---

## 📱 Project Overview

The University Complaint Management System replaces the traditional manual complaint process with a structured digital workflow.

Students can submit complaints with descriptions and image evidence, while administrators can manage and assign complaints to maintenance staff. Staff members can update complaint progress and mark issues as resolved.

### Main Complaint Flow

Student → Submit Complaint → Admin Review → Assign Staff → In Progress → Resolved

---

## ✨ Features

### 🔐 Authentication
- User registration
- Login
- Email validation
- Password validation
- Session persistence
- Logout
- Role-based access

### 👨‍🎓 Student Features
- Student dashboard
- Submit complaints
- Add complaint description
- Select complaint category
- Attach images
- View complaint history
- Track complaint status
- Profile management

### 👨‍💼 Administrator Features
- Administrator dashboard
- View submitted complaints
- Categorize complaints
- Assign complaints to staff
- Monitor complaint progress
- Manage complaint status

### 🔧 Staff Features
- Staff dashboard
- View assigned complaints
- View complaint details
- Update complaint progress
- Mark complaints as resolved

### 💾 Local Storage
- User/session persistence
- Local application data
- Offline-friendly architecture
- SharedPreferences integration

### 📷 Image Support
- Gallery image selection
- Camera/image evidence support
- Local image path handling

### 🎨 UI/UX
- Consistent color theme
- Reusable widgets
- Responsive layouts
- Status indicators
- Navigation drawers
- Form validation
- Empty and error states

---

## 🔄 Complaint Lifecycle

```text
┌─────────────────────┐
│       Student       │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ Submit Complaint    │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│       Pending       │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│   Admin Review      │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ Assign to Staff     │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│    In Progress      │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│ Staff Resolves      │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│      Resolved       │
└─────────────────────┘