# Deploy Agent - Automated Project Bootstrapping

## How to Run the Script
1. Clone the repository
2. Navigate to the project directory
3. Run the script:
```bash
./setup_project.sh
```
4. Enter a project name when prompted
5. Choose whether to update attendance thresholds

## How to Trigger the Archive Feature
- While the script is running, press `CTRL+C`
- The script will automatically:
  - Bundle the current state into an archive named `attendance_tracker_{input}_archive.tar.gz`
  - Delete the incomplete directory
  - Exit cleanly
## Here is video walkthrough
https://www.loom.com/share/4c95f48235304c99bbe3c74afae7d01a
