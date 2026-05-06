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
- Native macOS sidebar/detail layout with SF Symbols
- Accessibility labels for key checklist actions

## Tech Stack

- Swift
- SwiftUI
- Combine
- Codable JSON persistence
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
  ReminderBannerView.swift
  ReminderState.swift
  TodayOverviewView.swift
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
- MVVM-lite state management with reusable views
- Persistent local app data
- Low-friction productivity UX
- Wellbeing-oriented routine support
- Accessibility-aware interaction design

Resume-ready summary:

> Built a native macOS SwiftUI routine checklist app with persistent storage, daily progress tracking, editable checklist workflows, and gentle wellbeing reminders to support low-friction task completion.

## Roadmap

- Add README screenshots after the UI is visually finalized
- Add CSV / JSON import for structured checklist data
- Add weekly review and completion analytics
- Add WidgetKit support for a desktop Today Checklist widget
- Continue accessibility polish and keyboard navigation improvements
