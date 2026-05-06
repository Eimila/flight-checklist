# Flight Checklist

A native macOS SwiftUI routine checklist app for managing daily school, work, physical health, and mental health actions with a calm aviation-checklist workflow.

## Overview

Flight Checklist is designed as a low-friction daily execution system rather than a general todo app. It helps users focus on the current part of the day, check off small routine actions, and notice gentle wellbeing reminders before risks stack up.

The project is being shaped as a portfolio-ready macOS app prototype, with emphasis on SwiftUI structure, local persistence, accessibility-aware controls, and productivity/wellbeing workflows.

## Features

- Four routine modules: School, Work, Physical Health, and Mental Health
- Time-period based checklist views: Morning, Afternoon, and Evening
- Today Overview with daily completion rate and current focus count
- Add, edit, delete, and complete checklist items
- Local JSON persistence in Application Support
- Health risk reminders for stacked physical risk items
- Evening mental health reminder for incomplete core wellbeing actions
- JSON / CSV import center for structured checklist data
- Weekly review with completion rate, module distribution, and risk overview
- WidgetKit extension for a compact Today Checklist widget
- Native macOS sidebar/detail layout with SF Symbols
- Accessibility labels for key checklist actions

## Tech Stack

- Swift
- SwiftUI
- Combine
- WidgetKit
- Codable JSON persistence
- File importer for JSON / CSV data
- Xcode macOS app project

## Project Structure

```text
Flight Checklist/
  AddItemView.swift
  ChecklistDetailView.swift
  ChecklistItem.swift
  ChecklistRowView.swift
  ChecklistStore.swift
  ContentView.swift
  EditItemView.swift
  Flight_ChecklistApp.swift
  ImportCenterView.swift
  ImportChecklistItem.swift
  ImportParsing.swift
  ReminderBannerView.swift
  ReminderState.swift
  TodayOverviewView.swift
  WeeklyReview.swift
  WeeklyReviewView.swift
  WidgetSnapshotStore.swift
Flight Checklist Widget/
  FlightChecklistWidget.swift
```

## Running Locally

1. Open `Flight Checklist.xcodeproj` in Xcode.
2. Select `My Mac` as the run destination.
3. Press `Run`.

You can also build from the command line:

```bash
xcodebuild -project "Flight Checklist.xcodeproj" -scheme "Flight Checklist" -destination "platform=macOS" -derivedDataPath "../DerivedData" build
```

## Portfolio Notes

This project highlights:

- Native macOS SwiftUI app development
- WidgetKit extension setup and embedding
- MVVM-lite state management with reusable views
- Persistent local app data
- JSON / CSV parsing and file import workflows
- Weekly aggregation and progress analytics
- Low-friction productivity UX
- Wellbeing-oriented routine support
- Accessibility-aware interaction design

Resume-ready summary:

> Built a native macOS SwiftUI routine checklist app with persistent storage, daily progress tracking, editable checklist workflows, and gentle wellbeing reminders to support low-friction task completion.

P2 summary:

> Extended the app with JSON/CSV import, weekly review analytics, and a WidgetKit Today Checklist widget that reads a lightweight checklist snapshot from the main app.

## Roadmap

- Add README screenshots after the UI is visually finalized
- Add app group entitlement polish for production WidgetKit data sharing
- Add interactive widget actions with App Intents
- Continue accessibility polish and keyboard navigation improvements
