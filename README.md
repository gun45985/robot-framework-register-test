# Robot Framework Register Page Automation

Automated UI test suite for the registration flow using **Robot Framework**, **SeleniumLibrary**, and the **Page Object Model (POM)** pattern.

## Project Structure
- `testcases/` — High-level test scenarios written in Gherkin (`Given / When / Then`) style.
- `keywords/` — Page-specific keywords (`RegisterPageKeywords.robot`, `HomePageKeywords.robot`) and reusable wrappers (`CommonKeywords.robot`).
- `resources/` — Environment configuration (`config.yaml`) and test input data (`testdata.yaml`).

## Prerequisites
- Python 3.x
- Google Chrome
- Required Python packages:
  ```bash
  pip install robotframework robotframework-seleniumlibrary pyyaml
  ```

## How to Run Tests
Run the registration test suite from the project root directory:
```bash
robot testcases/RegisterTestcases.robot
```
