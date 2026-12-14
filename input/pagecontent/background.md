The PreNUDGE project is an Austrian FFG funded research initiative.

In german, **PräNUDGE** stands for:

**Prä**vention und Gesundheitsförderung durch intelligente  
**Nu**tzung von  
**D**aten und Innovationen zur Stärkung der  
**Ge**sundheitskompetenz  

Translated to English, this means: 

Prevention and Health Promotion through Intelligent  
Use of  
Data and Innovations to Strengthen  
Health Literacy  

#### Why

We aim for Austria to **stay healthy longer**.

To achieve this, health indicators of the Austrian population should be **systematically collected** and **made available for evidence-based prevention**.

[![aim](PreNUDGE_Vision.png){: style="width: 100%"}](PreNUDGE_Vision.png)

#### How

We collaborate by leveraging the knowledge and vision of **14 different companies**:

- AstraZeneca – Pharmaceutical expertise and access to millions of patients for evidence-based prevention data.
- APCA – Consulting competence for health policy and implementation of national prevention strategies.
- dccx – Technological platform solutions and digital infrastructure for data collection and management.
- Duervation – Specialization in data analysis and behavioral insights for prevention programs.
- Future Health Lab – Innovation and research in future-oriented health promotion and technology.
- Kurvenkratzer – das Magazin – Media reach and storytelling for communication and awareness of health projects.
- medicus.ai – Artificial intelligence and machine learning for health profiles and risk prediction.
- telbiomed – Biomedical and telemetric technologies for capturing health indicators.
- AIT Austrian Institute of Technology – Research competence and technological innovation in applied research.
- Joanneum Research – Extramural research and expertise in health systems and prevention research.
- Medizinische Universität Graz – Medical expertise and clinical validation of health indicators.
- Medizinische Universität Wien – Academic excellence and clinical expertise in preventive medicine.
- Universität Wien – Research competence in data science, public health, and behavioral economics.
- Wirtschaftsuniversität Wien – Expertise in economics, incentive design, and behavioral economics for nudging strategies.

#### What

We will **focus** on:
- Investigation of motivational factors and incentivization measures (nudging) for participation and adherence to prevention programs
- Definition of a standardized set of health indicators for prevention work and analyses for 4 disease entities (Diabetes mellitus Type 2, colon cancer, depression and COPD)
- Development of a platform for creating health profiles of Austrian citizens
- Establishment of an ecosystem of app providers for collecting health indicators: interface between citizens and platform
- Making the platform accessible for primary and secondary data use
- Ensuring sustainable utilization

The current standardized set of health indicators is maintained in the [**PreNUDGE Health Profile**](https://jr-health.github.io/prenudge-health-profile/); the indicators already specified in this IG are listed in the [overview on the home page](index.html).

#### Health Profile categories and indicators

The health indicators are maintained in the [**PreNUDGE Health Profile**](https://jr-health.github.io/prenudge-health-profile/), a catalogue of categories and indicators with medical metadata. The code systems below are generated from its machine-readable export [`health-profile.json`](https://github.com/jr-health/prenudge-health-profile/blob/main/health-profile.json); the code is the Health Profile key:

- [Health Profile Categories](CodeSystem-prenudge-hp-category.html) (e.g. `anthropometry`, `sleep`)
- [Health Profile Indicators](CodeSystem-prenudge-hp-observation.html) (e.g. `body-mass-index`, `sleep-quality`); the property `category` gives the category of each indicator.

Every narrow observation profile and every questionnaire states its category and indicator in `useContext` (code `focus`), e.g. the BMI profile carries `anthropometry` and `body-mass-index`. A questionnaire that feeds several indicators (e.g. WHOQOL-BREF: quality of life score and sleep quality) carries all of them. Apps and portals can use these codes to group data; colour, icon and texts for display come from the Health Profile metadata, joined by the same key. The [overview on the home page](index.html) lists all assignments.

The code systems and the assignments are generated and checked against the Health Profile by `scripts/health_profile_mapping.py`. The broad standardized profiles (other quantities / other not quantities) carry no fixed assignment.

For more, see [https://prenudge.at](https://prenudge.at).