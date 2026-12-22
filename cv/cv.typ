// Source for files/cv.pdf. After editing, rebuild from the repo root with:
//   quarto typst compile cv/cv.typ files/cv.pdf

#set document(title: "Suraj Regmi - CV", author: "Suraj Regmi")
#set page(
  paper: "us-letter",
  margin: (x: 0.75in, y: 0.65in),
  footer: context align(center, text(8.5pt, fill: luma(100))[
    Suraj Regmi · #counter(page).display("1 / 1", both: true)
  ]),
)
#set text(font: "New Computer Modern", size: 10.5pt, lang: "en")
#set par(leading: 0.56em, spacing: 0.7em)
#set list(indent: 0.6em, body-indent: 0.5em, spacing: 0.56em)
#show link: set text(fill: rgb("#1f4e79"))
#show heading.where(level: 1): it => block(above: 1.15em, below: 0.7em, sticky: true)[
  #text(11.5pt, weight: "bold", smallcaps(it.body))
  #v(-0.75em)
  #line(length: 100%, stroke: 0.6pt)
]

// One role or degree: title and dates on the first line, place below.
#let entry(title, dates, org, place: none) = block(above: 0.95em, below: 0.6em, sticky: true)[
  #grid(
    columns: (1fr, auto),
    align: (left, right),
    row-gutter: 0.5em,
    strong(title), dates,
    emph(org), if place != none { emph(place) },
  )
]
#let award(what, year) = block(above: 0.56em, below: 0.56em, grid(columns: (1fr, auto), column-gutter: 1em, what, year))
#let me = strong[Regmi, S.]

#align(center)[
  #text(21pt, weight: "bold")[Suraj Regmi]
  #v(-0.7em)
  Chicago, IL · #link("mailto:regmi125@gmail.com")[regmi125\@gmail.com] ·
  #link("https://surajregmi.com")[surajregmi.com] ·
  #link("https://www.linkedin.com/in/suraj-regmi-8006b9a8/")[LinkedIn] ·
  #link("https://github.com/Suraj1127")[GitHub] ·
  #link("https://scholar.google.com/citations?user=bPjiCBMAAAAJ&hl=en")[Google Scholar]
]

= Experience

#entry("Senior Data Scientist", "Jun 2023 – Present", "Health Care Service Corporation", place: "Chicago, IL")
- Architected, designed, and developed an agentic AI solution that identifies overpayments across payment integrity concepts such as duplicate claims, delivering over \$3M in incremental ROI per year.
- Developed an end-to-end Coordination of Benefits (COB) solution implementing multiple NAIC COB rules, identifying \~\$50M in overpayments per year.
- Developed a postpay duplicate claims solution combining business rules and traditional machine learning, identifying \~\$35M in overpayments per year.
- Own the monthly payment integrity load pipeline, including its operation and maintenance, and deliver on requests from business stakeholders.

#entry("Graduate Research Assistant", "Aug 2021 – Apr 2023", "NASA IMPACT, University of Alabama in Huntsville", place: "Huntsville, AL")
- Developed transformer-based weather forecasting models in PyTorch using Swin Transformers.
- Raised aviation contrail detection recall by 30% using U-Net image segmentation models.
- Automated image ingestion and labeling services for Mars HiRISE imagery.

#entry("Data Science Intern", "Jun 2022 – Aug 2022", "Health Care Service Corporation", place: "Chicago, IL")
- Built a gradient-boosted model to flag overpaid claims (about \$2.1M per year), lifting F1 score by 17%.

#entry("Associate Data Scientist (Consultant)", "Jul 2018 – Aug 2021", "The World Bank", place: "Kathmandu, Nepal")
- Built a household-level poverty propensity model using deep factorization machines (F1 score of 0.81).
- Co-authored a genetic algorithm-based road network optimization paper that cut road construction cost by 60%.
- Developed the Python libraries `nepali-roman` and `pymobility` (40K+ downloads) and a real-time COVID-19 R-number dashboard for Nepal.
- Drove data storytelling with interactive maps and KPI dashboards that guided humanitarian response and policy papers.

#entry("AI Developer", "Feb 2018 – Aug 2018", "InfoDevelopers Pvt. Ltd.", place: "Kathmandu, Nepal")
- Led full-stack delivery of a Django Oscar e-commerce platform with ML-based recommendations.

= Education

#entry("MITx MicroMasters in Statistics and Data Science (General Track)", "Jan 2024 – Dec 2026", "Massachusetts Institute of Technology")
- GPA: 4.0
- Courses: Probability – The Science of Uncertainty and Data (6.431x); Fundamentals of Statistics (18.6501x); Machine Learning with Python: from Linear Models to Deep Learning (6.86x); Data Analysis: Statistical Modeling and Computation in Applications (6.419x); Capstone Exam in Statistics and Data Science (DS-CFx)

#entry("M.S. in Computer Science", "Aug 2021 – Apr 2023", "University of Alabama in Huntsville", place: "Huntsville, AL")
- GPA: 4.0
- Thesis: _Unsupervised Image Segmentation in Satellite Imagery Using Deep Learning_, advised by Dr. Huaming Zhang
- Relevant courses: Machine Learning, Deep Learning, Reinforcement Learning, Big Data, Data Mining, Algorithms

#entry("B.E. in Mechanical Engineering", "Aug 2013 – Jun 2017", "Visvesvaraya Technological University", place: "India")
- First Class with Distinction; Best Outgoing Student of the Year, 2017

= Skills

*Machine Learning and Data Science:* Python, PyTorch, TensorFlow, PySpark, scikit-learn, pandas, Matplotlib, SQL, Databricks, Git, LLM and agentic workflows

*Software:* Django, JavaScript, HTML/CSS, MongoDB

= Publications

#[
#set par(hanging-indent: 1.4em, spacing: 0.75em)
#show par: it => block(breakable: false, it)

Bearss, M., Hemming, N., #me, Alonso, J., Roark, N., Di, V., Petty, M. (2022). _Learning to Win Strike Force One with Autonomy._

Banick, R., #me, Sarma, N. (2022). _Exploring Smartphone Data to Estimate Mobility in India._

Banick, R., Heyns, A., #me (2021). Evaluation of rural roads construction alternatives according to seasonal service accessibility improvement using a novel multi-modal cost-time model: A study in Nepal's remote and mountainous Karnali province. _Journal of Transport Geography_, 93, 103057. #link("https://www.sciencedirect.com/science/article/abs/pii/S0966692321001101")[[Paper]]

Heyns, A., Banick, R., #me (2021). Roads development optimization for all-season service accessibility improvement in rural Nepal using a novel cost-time model and evolutionary algorithm. _World Bank Policy Research Working Paper_ 9526. #link("https://elibrary.worldbank.org/doi/epdf/10.1596/1813-9450-9526")[[Paper]]

Dixit, A., #me (2021). Use of alternative data: High frequency readout of the situation: COVID policies, mobility, and R-number. _arXiv:2109.00050_. #link("https://arxiv.org/abs/2109.00050")[[Paper]]

World Bank (2019). _Nepal Development Update, December 2019: Envisioning a Future Data Ecosystem in Federal Nepal._
]

= Honors and Awards

#award([Special Achievement Award, Data and Analytics Division, Health Care Service Corporation], "2024")
#award([Graduate Assistantship, NASA IMPACT, University of Alabama in Huntsville], "2021")
#award([Hacker Noon Contributor of the Year, Algorithms (57% of the votes)], "2020")
#award([Best Outgoing Student of the Year, Brindavan College of Engineering], "2017")
#award([Indian Embassy Scholarship, EdCIL (India) Limited], "2013")

= Teaching and Mentoring

#entry("Mentor", "Aug 2021 – Dec 2021", "Girls in Tech Nepal")
- Guided mentees on career paths and technical skills through weekly assignments and feedback.

#entry("Mentor", "Aug 2018 – Aug 2021", "Artificial Intelligence for Development (AID)")
- Facilitated AI workshops across the Kathmandu Valley to promote AI education in Nepal.
- Mentored fuse.ai open sessions run jointly by Fusemachines Nepal and AID.
- Mentored 20+ AI projects exhibited at AI Expo Nepal 2019.
