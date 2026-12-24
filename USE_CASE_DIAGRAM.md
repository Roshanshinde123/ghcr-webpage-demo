# 🎓 EduBridge: System Use Case Diagrams & Specifications
### Smart India Hackathon (SIH 2026) — Problem Statement ID: 26044
**"Portal for Academia - Industry Collaboration for Skill Mapping, Internships and Placement"**

---

## 📑 Table of Contents
1. [Executive Summary & System Scope](#1-executive-summary--system-scope)
2. [Actors & Role Definitions](#2-actors--role-definitions)
3. [Master System Use Case Diagram](#3-master-system-use-case-diagram)
4. [Subsystem-Specific Use Case Diagrams](#4-subsystem-specific-use-case-diagram)
   - [4.1 Student Scholar & Skill Gap Subsystem](#41-student-scholar--skill-gap-subsystem)
   - [4.2 Industry Recruitment & Candidate Funnel Subsystem](#42-industry-recruitment--candidate-funnel-subsystem)
   - [4.3 Academician & Mentorship Management Subsystem](#43-academician--mentorship-management-subsystem)
   - [4.4 Institution Admin & Curriculum Gap Subsystem](#44-institution-admin--curriculum-gap-subsystem)
   - [4.5 Alumni Engagement & Mentorship Subsystem](#45-alumni-engagement--mentorship-subsystem)
   - [4.6 Background Engines & System Services](#46-background-engines--system-services)
5. [Use Case Relationship Matrix (`<<include>>` & `<<extend>>`)](#5-use-case-relationship-matrix-include--extend)
6. [Detailed Use Case Specifications](#6-detailed-use-case-specifications)
7. [System Route & Component Traceability Matrix](#7-system-route--component-traceability-matrix)

---

## 1. Executive Summary & System Scope

**EduBridge** is a unified, full-stack Academia-Industry collaboration portal designed for Indian technical universities and engineering colleges. It bridges curriculum voids, streamlines campus hiring, enables mentorship, and empowers academic governing bodies with data-driven insights.

### Core System Capabilities:
* **Explainable Matching Engine**: Computes compatibility:
  $$\text{Match Score} = 0.70 \times \text{SkillMatch} + 0.20 \times \text{BranchMatch} + 0.10 \times \text{CgpaEligibility}$$
* **Multi-Branch Taxonomy**: Supports 6 departments (CSE, IT, ENTC, MECH, CIVIL, EE) and 11 specialized engineering branches.
* **Curriculum Gap Radar**: Compares real-time corporate skill demand against student assessment benchmarks for Board of Studies syllabus reform.
* **Verifiable Digital Portfolios**: Delivers verifiable credentials with institutional verification seals.
* **Alumni & Faculty Mentorship**: Facilitates 1-on-1 scheduling, community discussion feeds, and referrals.

---

## 2. Actors & Role Definitions

### 2.1 Primary Actors (Human)
| Actor | Description | Key Responsibilities |
| :--- | :--- | :--- |
| **Student / Scholar** | Enrolled engineering undergraduate/postgraduate student. | Takes assessments, benchmarks skills, applies for internships/jobs, books mentorships, shares portfolio. |
| **Industry Recruiter** | Corporate talent acquisition manager / employer. | Posts opportunities with weighted criteria, ranks applicants via match engine, manages hiring pipelines. |
| **Academician / Faculty** | Professor, HOD, or Academic Mentor. | Mentors scholars, reviews capstone projects, applies for industry research grants/collaborations. |
| **Institution Admin / TPO** | Training & Placement Officer (TPO) / Dean / Admin. | Audits placement records, analyzes institutional curriculum gaps, manages student & faculty rosters. |
| **Alumni / Mentor** | Graduated scholar working in industry. | Mentors juniors, posts community updates & referrals, engages with institutional events. |

### 2.2 Secondary / Supporting Actors (Subsystems & Services)
| Subsystem Actor | Type | Description |
| :--- | :--- | :--- |
| **Deterministic Matching Engine** | Automated Service | Computes multi-dimensional compatibility scores based on skills, branch, and CGPA. |
| **Online Code Execution Engine** | Sandbox Service | Compiles, runs, and grades student coding submissions against test cases. |
| **Notification & Messaging Service**| Communication Engine | Manages direct peer messages, real-time alerts, and status change notifications. |
| **Authentication & RBAC Provider** | Security Service | Handles JWT authentication, bcrypt hashing, and role-based access validation. |

---

## 3. Master System Use Case Diagram

```mermaid
flowchart TD
    %% Define Primary Actors
    subgraph Primary_Actors ["👤 Primary Actors"]
        Student["🎓 Student / Scholar"]
        Recruiter["🏢 Industry Recruiter"]
        Faculty["👨‍🏫 Academician / Faculty"]
        TPO["🏛️ Institution Admin / TPO"]
        Alumni["💼 Alumni Mentor"]
    end

    %% System Boundary
    subgraph EduBridge_System ["🌐 EduBridge Platform Boundary"]
        
        %% Core Authentication
        UC_Auth(["UC-01: Authenticate & Manage Session"])
        
        %% Student Use Cases
        subgraph Student_Module ["🎓 Student Services"]
            UC_SProfile(["UC-02: Manage Academic & Skill Profile"])
            UC_SAssess(["UC-03: Attempt Technical & Aptitude Assessment"])
            UC_SCode(["UC-04: Attempt Live Coding Challenges"])
            UC_SGap(["UC-05: Analyze Career Role Skill Gap"])
            UC_SOpp(["UC-06: Explore Opportunities & Match Breakdown"])
            UC_SApply(["UC-07: Apply & Track Application Lifecycle"])
            UC_SPortfolio(["UC-08: Generate Verifiable Digital Portfolio"])
            UC_SReqMentor(["UC-09: Request 1-on-1 Mentorship"])
        end

        %% Recruiter Use Cases
        subgraph Industry_Module ["🏢 Industry & Recruitment Services"]
            UC_IPost(["UC-10: Post Opportunity with Skill Weights"])
            UC_IRank(["UC-11: Review & Rank Candidates via Matching Engine"])
            UC_IPipeline(["UC-12: Manage Applicant Hiring Funnel"])
            UC_IProfile(["UC-13: Manage Corporate Profile & Hiring Domains"])
        end

        %% Faculty Use Cases
        subgraph Academic_Module ["👨‍🏫 Academic & Mentorship Services"]
            UC_FMentor(["UC-14: Manage Mentorship Requests & Sessions"])
            UC_FResearch(["UC-15: Explore Joint Industry Research & Grants"])
            UC_FProfile(["UC-16: Maintain Faculty Expertise & Research Profile"])
        end

        %% TPO / Admin Use Cases
        subgraph Admin_Module ["🏛️ Institutional & Placement Governance"]
            UC_ACurriculum(["UC-17: Analyze Institutional Curriculum Gap Radar"])
            UC_APlacement(["UC-18: Audit Placement Stats & Department Readiness"])
            UC_ARoster(["UC-19: Manage Student & Faculty Rosters"])
            UC_AConfig(["UC-20: Configure Institution & Branch Taxonomy"])
        end

        %% Alumni Use Cases
        subgraph Alumni_Module ["💼 Alumni & Community Services"]
            UC_ALPost(["UC-21: Post Community Insights & Job Referrals"])
            UC_ALMentor(["UC-22: Provide Industry Mentorship"])
            UC_ALEvents(["UC-23: Register & Host Alumni Events"])
        end

        %% Common Communication
        UC_Msg(["UC-24: Send Real-Time In-App Messages"])
        UC_Notif(["UC-25: Receive Notification Alerts"])
    end

    %% Secondary Actors
    subgraph Secondary_Actors ["⚙️ System & Supporting Subsystems"]
        Engine_Match["🤖 Deterministic Matching Engine"]
        Engine_Code["💻 Sandbox Code Execution Engine"]
        Engine_Auth["🔐 JWT / RBAC Security Service"]
    end

    %% Actor to Use Case Connections
    Student --> UC_Auth
    Student --> UC_SProfile
    Student --> UC_SAssess
    Student --> UC_SCode
    Student --> UC_SGap
    Student --> UC_SOpp
    Student --> UC_SApply
    Student --> UC_SPortfolio
    Student --> UC_SReqMentor
    Student --> UC_Msg
    Student --> UC_Notif

    Recruiter --> UC_Auth
    Recruiter --> UC_IProfile
    Recruiter --> UC_IPost
    Recruiter --> UC_IRank
    Recruiter --> UC_IPipeline
    Recruiter --> UC_Msg
    Recruiter --> UC_Notif

    Faculty --> UC_Auth
    Faculty --> UC_FProfile
    Faculty --> UC_FMentor
    Faculty --> UC_FResearch
    Faculty --> UC_Msg
    Faculty --> UC_Notif

    TPO --> UC_Auth
    TPO --> UC_ACurriculum
    TPO --> UC_APlacement
    TPO --> UC_ARoster
    TPO --> UC_AConfig

    Alumni --> UC_Auth
    Alumni --> UC_ALPost
    Alumni --> UC_ALMentor
    Alumni --> UC_ALEvents
    Alumni --> UC_Msg

    %% Subsystem Links
    UC_Auth -.->|<<uses>>| Engine_Auth
    UC_SCode -.->|<<executes via>>| Engine_Code
    UC_SOpp -.->|<<computes score>>| Engine_Match
    UC_IRank -.->|<<sorts by>>| Engine_Match
```

---

## 4. Subsystem-Specific Use Case Diagrams

### 4.1 Student Scholar & Skill Gap Subsystem

```mermaid
flowchart LR
    Student(("🎓 Student"))

    subgraph Student_System ["Student Journey & Skill Enhancement"]
        UC_ViewDash(["View 5-Question Readiness Dashboard"])
        UC_AttemptMCQ(["Take MCQ Skill Assessment"])
        UC_AttemptCoding(["Solve Live Coding Challenges"])
        UC_ViewGaps(["View Career Track Gap Radar"])
        UC_ViewRoadmap(["Access Learning Roadmaps & Projects"])
        UC_SearchOpp(["Search Opportunities with Filter Criteria"])
        UC_ViewMatchBreakdown(["Inspect Explainable Match Breakdown"])
        UC_ApplyOpp(["Submit Application (1-Click Apply)"])
        UC_TrackApp(["Track Application Progress Pipeline"])
        UC_ExportPortfolio(["Export / Print Digital Credential Portfolio"])
        UC_BookMentor(["Book Mentorship Session"])
    end

    CodeEngine["💻 Code Execution Sandbox"]
    MatchEngine["🤖 Matching Engine"]

    Student --> UC_ViewDash
    Student --> UC_AttemptMCQ
    Student --> UC_AttemptCoding
    Student --> UC_ViewGaps
    Student --> UC_SearchOpp
    Student --> UC_ApplyOpp
    Student --> UC_TrackApp
    Student --> UC_ExportPortfolio
    Student --> UC_BookMentor

    UC_ViewGaps -.->|<<include>>| UC_ViewRoadmap
    UC_SearchOpp -.->|<<include>>| UC_ViewMatchBreakdown
    UC_AttemptCoding -.->|<<include>>| CodeEngine
    UC_ViewMatchBreakdown -.->|<<include>>| MatchEngine
```

---

### 4.2 Industry Recruitment & Candidate Funnel Subsystem

```mermaid
flowchart LR
    Recruiter(("🏢 Industry Recruiter"))

    subgraph Industry_System ["Industry Hiring & Applicant Management"]
        UC_ManageCompany(["Manage Company Profile & Hiring Domains"])
        UC_ViewRecDash(["View Recruitment Funnel & Talent Pool Stats"])
        UC_CreateJob(["Create & Publish Opportunity"])
        UC_SetCriteria(["Configure Skill Weights, Branch & CGPA Filters"])
        UC_ViewRanked(["View Candidates Ranked by Compatibility %"])
        UC_InspectMatch(["Inspect Student Skill Breakdown vs Requisition"])
        UC_AdvanceStage(["Advance Candidate Stage (Shortlist/Assess/Interview/Select)"])
        UC_RejectCandidate(["Reject Candidate with Feedback Reason"])
    end

    MatchEngine["🤖 Matching Engine"]

    Recruiter --> UC_ManageCompany
    Recruiter --> UC_ViewRecDash
    Recruiter --> UC_CreateJob
    Recruiter --> UC_ViewRanked
    Recruiter --> UC_AdvanceStage
    Recruiter --> UC_RejectCandidate

    UC_CreateJob -.->|<<include>>| UC_SetCriteria
    UC_ViewRanked -.->|<<include>>| UC_InspectMatch
    UC_ViewRanked -.->|<<uses>>| MatchEngine
```

---

### 4.3 Academician & Mentorship Management Subsystem

```mermaid
flowchart LR
    Faculty(("👨‍🏫 Academician / Faculty"))

    subgraph Academic_System ["Academic & Faculty Mentorship Portal"]
        UC_FacProfile(["Maintain Faculty Profile, Qualifications & Research"])
        UC_FacDash(["View Department Mentee Status & Active Requests"])
        UC_ReviewMentorReq(["Review Mentorship Requests"])
        UC_ScheduleSession(["Accept & Schedule Mentorship Meeting"])
        UC_ProvideFeedback(["Submit Guidance Notes & Action Items"])
        UC_ExploreGrants(["Browse Industry Research Grants & Collaboration Calls"])
        UC_ExpressGrantInterest(["Submit Joint Grant Proposal / Expression of Interest"])
    end

    Faculty --> UC_FacProfile
    Faculty --> UC_FacDash
    Faculty --> UC_ReviewMentorReq
    Faculty --> UC_ExploreGrants

    UC_ReviewMentorReq -.->|<<extend>>| UC_ScheduleSession
    UC_ScheduleSession -.->|<<include>>| UC_ProvideFeedback
    UC_ExploreGrants -.->|<<extend>>| UC_ExpressGrantInterest
```

---

### 4.4 Institution Admin & Curriculum Gap Subsystem

```mermaid
flowchart LR
    TPO(("🏛️ Institution Admin / TPO"))

    subgraph Admin_System ["Institutional Governance & Curriculum Intelligence"]
        UC_InstDash(["View Placement Rate & Department Readiness Overview"])
        UC_CurriculumRadar(["Inspect Curriculum Gap Radar by Department"])
        UC_ViewBOSActions(["View Actionable Syllabus Reform Signals for Board of Studies"])
        UC_ExportCurriculumReport(["Export Institutional Gap Report for FDP Planning"])
        UC_ManageRoster(["Manage & Filter Student and Faculty Roster"])
        UC_VerifyStudent(["Verify Student Credentials & Academic Standing"])
        UC_ConfigBranches(["Configure Institutional Department & Branch Taxonomy"])
        UC_AuditPlacementData(["Audit Historical Placement Records & Package Trends"])
    end

    TPO --> UC_InstDash
    TPO --> UC_CurriculumRadar
    TPO --> UC_ManageRoster
    TPO --> UC_ConfigBranches
    TPO --> UC_AuditPlacementData

    UC_CurriculumRadar -.->|<<include>>| UC_ViewBOSActions
    UC_CurriculumRadar -.->|<<extend>>| UC_ExportCurriculumReport
    UC_ManageRoster -.->|<<extend>>| UC_VerifyStudent
```

---

### 4.5 Alumni Engagement & Mentorship Subsystem

```mermaid
flowchart LR
    Alumni(("💼 Alumni"))
    Student(("🎓 Student"))

    subgraph Alumni_System ["Alumni Network & Community Feed"]
        UC_AlumniProfile(["Maintain Alumni Professional Profile & Company Role"])
        UC_ToggleMentorship(["Toggle Mentorship Availability & Topics"])
        UC_CreatePost(["Create Post / Share Industry Insights & Referrals"])
        UC_InteractPost(["Like & Comment on Community Discussions"])
        UC_AlumniMentor(["Accept Student Mentorship Appointments"])
        UC_AlumniEvents(["Register for Alumni Meetups & Institutional Webinars"])
    end

    Alumni --> UC_AlumniProfile
    Alumni --> UC_ToggleMentorship
    Alumni --> UC_CreatePost
    Alumni --> UC_InteractPost
    Alumni --> UC_AlumniMentor
    Alumni --> UC_AlumniEvents

    Student --> UC_InteractPost
```

---

### 4.6 Background Engines & System Services

```mermaid
flowchart TD
    subgraph Background_Engines ["⚙️ System Engines & Automated Processors"]
        subgraph Matching_Service ["Deterministic Multi-Dimensional Matching Engine"]
            E1["Fetch Student Skills, Branch, CGPA"]
            E2["Fetch Requisition Required Skills & Weights"]
            E3["Compute SkillMatch = Sum(min(Si, Ri) * Wi) / Sum(Ri * Wi) * 100"]
            E4["Compute BranchMatch = 100% (Eligible) / 0% (Ineligible)"]
            E5["Compute CgpaEligibility = 100% (>= min) / Scaled"]
            E6["Composite Score = 0.70*Skill + 0.20*Branch + 0.10*CGPA"]
            
            E1 --> E3
            E2 --> E3
            E3 --> E6
            E4 --> E6
            E5 --> E6
        end

        subgraph Assessment_Sandbox ["Coding Sandbox Execution Engine"]
            C1["Receive Code & Selected Language"]
            C2["Execute in Isolated Sandbox"]
            C3["Evaluate against Hidden & Public Test Cases"]
            C4["Return Execution Time, Memory, and Pass/Fail Verdict"]
            
            C1 --> C2 --> C3 --> C4
        end

        subgraph Notification_Engine ["Notification & Messaging Engine"]
            N1["Listen to State Changes (Application Status, Mentorship, Messages)"]
            N2["Generate In-App Notification Record"]
            N3["Update Unread Counter in Real-Time"]
            
            N1 --> N2 --> N3
        end
    end
```

---

## 5. Use Case Relationship Matrix (`<<include>>` & `<<extend>>`)

| Base Use Case | Related Use Case | Relationship | Condition / Description |
| :--- | :--- | :--- | :--- |
| **UC-06: Explore Opportunities** | **UC-11: Matching Engine Computation** | `<<include>>` | Opportunity cards always display real-time match %. |
| **UC-07: Apply to Opportunity** | **UC-01: Authenticate Session** | `<<include>>` | Student must have an active session to apply. |
| **UC-05: Analyze Career Role Gap** | **View Actionable Project Roadmaps** | `<<include>>` | Radar delta automatically generates step-by-step milestones. |
| **UC-10: Post Opportunity** | **Set Eligible Branches & Weights** | `<<include>>` | Recruiter must declare target engineering branches & skill weights. |
| **UC-17: Curriculum Gap Radar** | **Export Curriculum PDF / Audit Report**| `<<extend>>` | Extended when TPO/Dean requests offline Board of Studies dossier. |
| **UC-12: Manage Applicant Funnel**| **Reject Candidate with Reason** | `<<extend>>` | Extended only when recruiter moves candidate to `REJECTED` stage. |
| **UC-14: Review Mentorship Request**| **Schedule Google Meet / Video Link** | `<<extend>>` | Extended when faculty/alumni approves pending request. |
| **UC-08: Public Digital Portfolio**| **PDF / Print Export** | `<<extend>>` | Extended when student or recruiter initiates print/download. |

---

## 6. Detailed Use Case Specifications

### 6.1 UC-05: Analyze Career Role Skill Gap
* **Primary Actor**: Student / Scholar
* **Preconditions**: Student is authenticated and has attempted at least one baseline skill/coding assessment.
* **Trigger**: Student navigates to the Career Role Gap page (`/student/career-gaps`).
* **Main Success Scenario**:
  1. Student selects a target career profile (e.g., *Java Backend Developer*, *VLSI Design Engineer*, *Structural CAD Analyst*).
  2. System queries student’s current verified proficiency vector across key skill dimensions.
  3. System retrieves industry benchmark baseline values for the selected role.
  4. System renders a Recharts Radar Chart overlaying **Student Scores** vs **Industry Benchmark**.
  5. System calculates ranked deficit deltas (e.g., Spring Boot: -40%, System Design: -30%).
  6. System displays curated project roadmaps and course modules tailored to close top deficits.
* **Postconditions**: Student gains clarity on exact hiring gaps and actionable remediation steps.

---

### 6.2 UC-07: Apply & Track Opportunity Lifecycle
* **Primary Actor**: Student / Scholar
* **Supporting Actor**: Industry Recruiter, Notification Engine
* **Preconditions**: Student profile is complete with branch, CGPA, and resume/portfolio link.
* **Trigger**: Student clicks "1-Click Apply" on an active opportunity card.
* **Main Success Scenario**:
  1. System verifies candidate branch and minimum CGPA eligibility.
  2. System packages current profile snapshot, skill scores, and match breakdown into an `Application` entity.
  3. Application status is set to `APPLIED`.
  4. Recruiter receives notification of a new candidate submission.
  5. Student views live stage progression on `/student/applications` (`Applied` ➔ `Shortlisted` ➔ `Assessment` ➔ `Interview` ➔ `Selected`).
* **Alternate Flow (Ineligible Candidate)**:
  - If student's branch is not in the company's approved branch list, the system displays a clear warning modal indicating branch mismatch but permits submission with explicit eligibility flag.
* **Postconditions**: Application record persisted in database with audit timestamps.

---

### 6.3 UC-10: Post Opportunity with Skill Weights & Branch Targeting
* **Primary Actor**: Industry Recruiter
* **Preconditions**: Recruiter is logged into a verified company account.
* **Trigger**: Recruiter navigates to `/industry/post` and submits job form.
* **Main Success Scenario**:
  1. Recruiter enters opportunity details (Title, Type, Location, Stipend/Salary, Description).
  2. Recruiter selects eligible engineering departments and branches (CSE, AI-DS, ENTC, etc.).
  3. Recruiter inputs minimum CGPA cutoff (e.g., 7.50).
  4. Recruiter defines required skills and assigns importance weights ($W_i \in [1, 5]$).
  5. System persists opportunity and activates it in the student marketplace.
* **Postconditions**: Opportunity becomes discoverable and dynamically ranked for all eligible students.

---

### 6.4 UC-17: Institutional Curriculum Gap Radar
* **Primary Actor**: Institution Admin / TPO / Dean
* **Preconditions**: Admin is authenticated with institutional administrator credentials.
* **Trigger**: Admin navigates to `/admin/curriculum-gap`.
* **Main Success Scenario**:
  1. Admin selects engineering department (e.g., *Computer Science & Engineering* or *Mechanical Engineering*).
  2. System aggregates corporate skill weightings across all active postings for that department.
  3. System aggregates average student skill assessment scores across all enrolled scholars.
  4. System renders interactive comparative radar chart displaying **Industry Demand** vs **Student Proficiency**.
  5. System flags critical curriculum deficits (e.g., Docker/Kubernetes gap: -48%, Cloud Native: -52%).
  6. System displays recommended syllabus reform actions for the Board of Studies and suggested Faculty Development Programs (FDP).
* **Postconditions**: Institution obtains actionable academic governance intelligence.

---

## 7. System Route & Component Traceability Matrix

| Use Case ID | Use Case Name | Primary Actor | Frontend Route / Component | Backend API Endpoint |
| :--- | :--- | :--- | :--- | :--- |
| **UC-01** | User Authentication & Role Switch | All Roles | `/login`, `/register`, `DemoSwitcherBar` | `POST /api/auth/login`, `POST /api/auth/register` |
| **UC-02** | Manage Academic Profile | Student | `/student/profile` (`StudentProfilePage.tsx`) | `GET/PUT /api/auth/profile/student` |
| **UC-03** | MCQ Skill Assessment | Student | `/student/assessment` (`SkillAssessmentPage.tsx`) | `GET/POST /api/skills/assessment` |
| **UC-04** | Live Coding Assessment | Student | `/student/assessment/code` (`CodingAssessmentPage.tsx`)| `POST /api/skills/code/execute` |
| **UC-05** | Career Role Gap Analysis | Student | `/student/career-gaps` (`CareerRoleGapPage.tsx`) | `GET /api/skills/career-tracks` |
| **UC-06** | Explore Opportunities | Student | `/student/opportunities` (`OpportunitiesPage.tsx`) | `GET /api/opportunities` |
| **UC-07** | Apply & Track Applications | Student | `/student/applications` (`MyApplicationsPage.tsx`) | `POST /api/applications`, `GET /api/applications/my` |
| **UC-08** | Digital Portfolio & Public Seal | Student / Public | `/portfolio/:slug` (`PublicPortfolioPage.tsx`) | `GET /api/portfolio/:slug` |
| **UC-09** | Request Mentorship | Student | `/student/alumni` (`AlumniDirectoryPage.tsx`) | `POST /api/mentorship/request` |
| **UC-10** | Post Opportunity & Weights | Recruiter | `/industry/post` (`PostOpportunityPage.tsx`) | `POST /api/opportunities` |
| **UC-11** | Rank Candidates by Match % | Recruiter | `/industry/applicants` (`ApplicantReviewPage.tsx`) | `GET /api/applications/opportunity/:id` |
| **UC-12** | Advance Applicant Funnel | Recruiter | `/industry/applicants` (`ApplicantReviewPage.tsx`) | `PATCH /api/applications/:id/status` |
| **UC-13** | Manage Corporate Profile | Recruiter | `/industry/profile` (`CompanyProfilePage.tsx`) | `GET/PUT /api/auth/profile/company` |
| **UC-14** | Manage Faculty Mentorship | Faculty | `/academician/mentorship` (`MentorshipManagementPage.tsx`)| `GET/PATCH /api/mentorship/faculty` |
| **UC-15** | Joint Research Grants | Faculty | `/academician/opportunities` (`AcademicianOpportunitiesPage.tsx`)| `GET /api/opportunities/research` |
| **UC-16** | Manage Faculty Profile | Faculty | `/academician/profile` (`FacultyProfilePage.tsx`) | `GET/PUT /api/auth/profile/academician` |
| **UC-17** | Curriculum Gap Radar | Admin / TPO | `/admin/curriculum-gap` (`CurriculumGapRadarPage.tsx`) | `GET /api/analytics/curriculum-gap` |
| **UC-18** | Placement Stats & Audit | Admin / TPO | `/admin/placement-stats` (`PlacementStatsPage.tsx`) | `GET /api/analytics/placement-stats` |
| **UC-19** | Manage Student/Faculty Roster | Admin / TPO | `/admin/roster` (`RosterPage.tsx`) | `GET /api/analytics/roster` |
| **UC-20** | Institution & Branch Config | Admin / TPO | `/admin/settings` (`InstitutionSettingsPage.tsx`) | `GET/PUT /api/analytics/institution` |
| **UC-21** | Alumni Feed & Referrals | Alumni | `/alumni/dashboard` (`AlumniDashboard.tsx`) | `GET/POST /api/alumni/posts` |
| **UC-22** | Alumni Mentorship Delivery | Alumni | `/alumni/dashboard` (`AlumniDashboard.tsx`) | `GET/PATCH /api/mentorship/alumni` |
| **UC-23** | Alumni & Campus Events | All Roles | `/student/events` (`StudentEventsPage.tsx`) | `GET/POST /api/alumni/events` |
| **UC-24** | Real-Time Peer Messages | All Roles | `/messages` (`MessagesPage.tsx`) | `GET/POST /api/messages` |
| **UC-25** | System Notification Alerts | All Roles | `Header.tsx` Notification Bell | `GET/PATCH /api/notifications` |

---

## 8. Summary of Use Case Coverage

| Metric | Count |
| :--- | :--- |
| **Total Primary Actors** | 5 (Student, Recruiter, Academician, Admin/TPO, Alumni) |
| **Total Supporting Subsystems** | 4 (Matching Engine, Code Sandbox, Messaging/Notifs, Auth/RBAC) |
| **Total Documented Use Cases** | 25 Core Use Cases |
| **Target Engineering Branches Covered** | 11 Branches across 6 Major Engineering Departments |
| **Matching Formula Standard** | $0.70 \times \text{Skill} + 0.20 \times \text{Branch} + 0.10 \times \text{CGPA}$ |

---
*Generated for EduBridge Platform • SIH 2026 Academic-Industry Collaboration Portal*
