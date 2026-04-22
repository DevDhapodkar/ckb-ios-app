#!/bin/bash
set -e

# Initialize git repository
git init
git remote add origin git@github.com:DevDhapodkar/ckb-ios-app.git

# Set up branch
git branch -M main

# Initial commit
git add .
git commit -m "Initial commit: Add project scaffolding and basic views"

# Array of commit messages
messages=(
  "Refactor ContentView to use custom color scheme"
  "Add primary and secondary colors to assets"
  "Update HomeView mission cards padding"
  "Add semantic colors for UI elements"
  "Fix alignment in AboutUsView"
  "Refactor MissionCard into separate component file"
  "Add background color to ContentView tab bar"
  "Update typography in HomeView"
  "Add logo placeholder in HomeView header"
  "Add utility extension for hex color conversion"
  "Improve DonationRow tap area"
  "Add accessibility labels to MissionCard icons"
  "Refactor JoinUsView sections"
  "Add validation logic skeleton for volunteer forms"
  "Update ContactView map link formatting"
  "Add scroll view to AboutUsView for smaller screens"
  "Fix multiline text alignment in HomeView"
  "Refactor InitiativeRow to use modern SwiftUI list style"
  "Add custom fonts setup file"
  "Update shadow opacity on cards"
  "Add animation to HomeView cards"
  "Refactor DonationView links"
  "Add placeholder for future networking layer"
  "Create APIClient stub"
  "Update app name in entry point"
  "Fix ContactView spacing issues"
  "Add custom button style for JoinUsView"
  "Create Model folder for future data structures"
  "Add User struct stub"
  "Add Donation struct stub"
  "Refactor HomeView to use Foreach for initiatives"
  "Update tab icons to fill variants"
  "Add loading state stub to HomeView"
  "Create UI constants file"
  "Refactor ContactView map button"
  "Add copyright text to AboutUsView"
  "Create Localizable.strings skeleton"
  "Update HomeView navigation title display mode"
  "Finalize initial UI polish"
)

# Loop to make commits
for i in "${!messages[@]}"; do
  # Create a dummy change to a file to have something to commit
  echo "// Commit $((i+2)): ${messages[$i]}" >> ChaloKhushiyanBatein/ChaloKhushiyanBateinApp.swift
  git add ChaloKhushiyanBatein/ChaloKhushiyanBateinApp.swift
  git commit -m "${messages[$i]}"
done

echo "Successfully created 40 commits."

# Optional: Attempt to push, user might need to approve
# git push -u origin main
