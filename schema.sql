

DROP DATABASE IF EXISTS ai_marketplace;
CREATE DATABASE ai_marketplace;
USE ai_marketplace;


CREATE TABLE Developer (
    developer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name   VARCHAR(50)  NOT NULL,
    last_name    VARCHAR(50)  NOT NULL,
    email        VARCHAR(100) UNIQUE NOT NULL,
    phone        VARCHAR(20),
    country      VARCHAR(50),
    join_date    DATE
);

CREATE TABLE Category (
    category_id   INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description   TEXT
);

CREATE TABLE AI_Agent (
    agent_id     INT PRIMARY KEY AUTO_INCREMENT,
    agent_name   VARCHAR(100) NOT NULL,
    description  TEXT,
    developer_id INT,
    category_id  INT,
    base_price   DECIMAL(10,2) NOT NULL,
    version      VARCHAR(10) DEFAULT '1.0',
    launch_date  DATE,
    status       ENUM('Active','Beta','Inactive'),
    FOREIGN KEY (developer_id) REFERENCES Developer(developer_id),
    FOREIGN KEY (category_id)  REFERENCES Category(category_id)
);

CREATE TABLE Client (
    client_id    INT PRIMARY KEY AUTO_INCREMENT,
    first_name   VARCHAR(50)  NOT NULL,
    last_name    VARCHAR(50)  NOT NULL,
    email        VARCHAR(100) UNIQUE NOT NULL,
    company_name VARCHAR(100),
    country      VARCHAR(50),
    join_date    DATE,
    account_type ENUM('Individual','Business')
);

CREATE TABLE Subscription_Plan (
    plan_id          INT PRIMARY KEY AUTO_INCREMENT,
    plan_name        VARCHAR(50)   NOT NULL,
    price_multiplier DECIMAL(4,2)  NOT NULL,
    api_call_limit   INT           NOT NULL,
    support_level    VARCHAR(50),
    duration_days    INT DEFAULT 30
);

CREATE TABLE Subscription (
    subscription_id INT PRIMARY KEY AUTO_INCREMENT,
    client_id       INT,
    agent_id        INT,
    plan_id         INT,
    start_date      DATE NOT NULL,
    end_date        DATE NOT NULL,
    status          ENUM('Active','Expired','Cancelled'),
    auto_renew      BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (client_id) REFERENCES Client(client_id),
    FOREIGN KEY (agent_id)  REFERENCES AI_Agent(agent_id),
    FOREIGN KEY (plan_id)   REFERENCES Subscription_Plan(plan_id)
);

CREATE TABLE Payment (
    payment_id      INT PRIMARY KEY AUTO_INCREMENT,
    subscription_id INT,
    amount          DECIMAL(10,2) NOT NULL,
    payment_date    DATE,
    payment_method  VARCHAR(50),
    status          ENUM('Completed','Failed','Pending'),
    transaction_id  VARCHAR(100) UNIQUE,
    FOREIGN KEY (subscription_id) REFERENCES Subscription(subscription_id)
);

CREATE TABLE Review (
    review_id   INT PRIMARY KEY AUTO_INCREMENT,
    client_id   INT,
    agent_id    INT,
    rating      INT CHECK (rating BETWEEN 1 AND 5),
    comment     TEXT,
    review_date DATE,
    FOREIGN KEY (client_id) REFERENCES Client(client_id),
    FOREIGN KEY (agent_id)  REFERENCES AI_Agent(agent_id)
);

CREATE TABLE Usage_Log (
    log_id           INT PRIMARY KEY AUTO_INCREMENT,
    subscription_id  INT,
    usage_date       DATE NOT NULL,
    api_calls_made   INT,
    tokens_consumed  INT,
    response_time_ms INT,
    FOREIGN KEY (subscription_id) REFERENCES Subscription(subscription_id)
);

CREATE TABLE Capability (
    capability_id   INT PRIMARY KEY AUTO_INCREMENT,
    capability_name VARCHAR(100) UNIQUE NOT NULL,
    description     TEXT
);

CREATE TABLE Agent_Capability (
    agent_id      INT,
    capability_id INT,
    PRIMARY KEY (agent_id, capability_id),
    FOREIGN KEY (agent_id)      REFERENCES AI_Agent(agent_id),
    FOREIGN KEY (capability_id) REFERENCES Capability(capability_id)
);


CREATE INDEX idx_agent_developer   ON AI_Agent(developer_id);
CREATE INDEX idx_subscription_client ON Subscription(client_id);
CREATE INDEX idx_payment_status    ON Payment(status);
CREATE INDEX idx_review_agent      ON Review(agent_id);





-- developer
INSERT INTO Developer (first_name, last_name, email, phone, country, join_date) VALUES
('Ali',      'Hassan',    'ali@dev.com',      '03001111111', 'Pakistan',    '2023-01-15'),
('Sara',     'Khan',      'sara@dev.com',     '03002222222', 'India',       '2023-03-20'),
('James',    'Lee',       'james@dev.com',    '01234567890', 'USA',         '2022-11-10'),
('Fatima',   'Malik',     'fatima@dev.com',   '03003333333', 'Pakistan',    '2023-06-01'),
('Chen',     'Wei',       'chen@dev.com',     '08012345678', 'China',       '2023-08-15'),
('John',     'Doe',       'john@dev.com',     '01415551234', 'USA',         '2023-01-10'),
('Ayesha',   'Ahmed',     'ayesha@dev.com',   '03214567890', 'Pakistan',    '2023-02-14'),
('Michael',  'Smith',     'michael@dev.com',  '01512555678', 'UK',          '2023-03-05'),
('Elena',    'Petrova',   'elena@dev.com',    '07912345678', 'Russia',      '2023-04-12'),
('Hiroshi',  'Tanaka',    'hiroshi@dev.com',  '08190123456', 'Japan',       '2023-05-19'),
('Zainab',   'Bibi',      'zainab@dev.com',   '03339876543', 'Pakistan',    '2023-06-25'),
('David',    'Warner',    'david@dev.com',    '06129876543', 'Australia',   '2023-07-30'),
('Amelie',   'Dubois',    'amelie@dev.com',   '03314567890', 'France',      '2023-08-05'),
('Carlos',   'Santana',   'carlos@dev.com',   '03452109876', 'Mexico',      '2023-09-11'),
('Rahul',    'Sharma',    'rahul@dev.com',    '09198765432', 'India',       '2023-10-01'),
('Bilal',    'Siddiqui',  'bilal@dev.com',    '03005554443', 'Pakistan',    '2023-10-15'),
('Sofia',    'Loren',     'sofia@dev.com',    '03906543210', 'Italy',       '2023-11-20'),
('Kofi',     'Annan',     'kofi@dev.com',     '02332445566', 'Ghana',       '2023-12-01'),
('Lucas',    'Silva',     'lucas@dev.com',    '05511998877', 'Brazil',      '2023-12-15'),
('Min-jun',  'Kim',       'kim@dev.com',      '08210112233', 'South Korea', '2024-01-05'),
('Osman',    'Bey',       'osman@dev.com',    '09053211122', 'Turkey',      '2024-01-20'),
('Zoya',     'Rehman',    'zoya@dev.com',     '03123456781', 'Pakistan',    '2024-02-02'),
('William',  'Brown',     'william@dev.com',  '04420794601', 'UK',          '2024-02-18'),
('Chloe',    'Vander',    'chloe@dev.com',    '03120123456', 'Netherlands', '2024-03-01'),
('Arif',     'Alvi',      'arif@dev.com',     '03451234567', 'Pakistan',    '2024-03-15'),
('Emma',     'Watson',    'emma@dev.com',     '01632960000', 'USA',         '2024-04-10'),
('Arjun',    'Verma',     'arjun@dev.com',    '09194445556', 'India',       '2024-04-25'),
('Hamza',    'Ali',       'hamza@dev.com',    '03007778889', 'Pakistan',    '2024-05-01'),
('Lin',      'Zheng',     'lin@dev.com',      '08613911112', 'China',       '2024-05-15'),
('Omar',     'Farooq',    'omar@dev.com',     '09665011122', 'Saudi Arabia','2024-06-02'),
('Sana',     'Javed',     'sana@dev.com',     '03341234567', 'Pakistan',    '2024-06-20'),
('Daniel',   'Craig',     'daniel@dev.com',   '04420794609', 'UK',          '2024-07-05'),
('Priyah',   'Patel',     'priyah@dev.com',   '09195556667', 'India',       '2024-07-19'),
('Mustafa',  'Kamal',     'mustafa@dev.com',  '03219998887', 'Pakistan',    '2024-08-01'),
('Anna',     'Schmidt',   'anna@dev.com',     '04917112345', 'Germany',     '2024-08-15'),
('Gabriel',  'Moreau',    'gabriel@dev.com',  '03322114455', 'France',      '2024-09-02'),
('Usman',    'Khan',      'usman@dev.com',    '03014445556', 'Pakistan',    '2024-09-18'),
('Liam',     'Neeson',    'liam@dev.com',     '03531609123', 'Ireland',     '2024-10-05'),
('Yuki',     'Sato',      'yuki@dev.com',     '08190333444', 'Japan',       '2024-10-22'),
('Tayyaba',  'Riaz',      'tayyaba@dev.com',  '03157776665', 'Pakistan',    '2024-11-12');

-- CATEGORIES 
INSERT INTO Category (category_name, description) VALUES
('Writing',                 'AI agents for content creation'),
('Coding',                  'AI agents for software development'),
('Analysis',                'AI agents for data analysis'),
('Customer Support',        'AI agents for helpdesk'),
('Marketing',               'AI agents for digital marketing'),
('Design',                  'AI agents for generating images and layouts'),
('Audio Generation',        'AI for voiceovers and music creation'),
('Video Editing',           'Automated video production and slicing'),
('SEO Optimization',        'Search engine optimization automated tools'),
('Translation',             'Language translation and localization'),
('Legal Tech',              'Contract analysis and legal drafting'),
('Medical Diagnosis',       'AI support for medical image analysis'),
('Finance Bot',             'Automated trading and portfolio analysis'),
('Cybersecurity',           'Threat detection and penetration testing'),
('E-commerce',              'Product descriptions and recommendation engines'),
('HR Automation',           'Resume screening and interview evaluation'),
('Logistics',               'Route optimization and supply chain management'),
('Education',               'Personalized tutoring and grading assistants'),
('Gaming AI',               'NPC behavior generation and game balancing'),
('Data Cleaning',           'Automating dataset deduplication and cleaning'),
('Social Media',            'Auto-scheduling and post generation'),
('Real Estate',             'Property valuation and market predictions'),
('Agriculture Tech',        'Crop health assessment and yield estimation'),
('Robotics Control',        'Automation scripts for mechanical arms'),
('Sentiment Analysis',      'Social listening and review analysis'),
('Chatbot Building',        'No-code chatbot assembly lines'),
('Fraud Detection',         'Banking transaction anomaly spotters'),
('Biotech',                 'Protein folding and drug discovery assistance'),
('Cloud Management',        'AWS/Azure cost and architecture optimizer'),
('Personal Assistant',      'Scheduling, emails, and daily summaries'),
('Sales Outreach',          'Cold email drafting and lead scoring'),
('Speech to Text',          'High accuracy transcription engines'),
('Text to Speech',          'Hyper-realistic voice synthesis'),
('Data Visualization',      'Automated chart and dashboard builders'),
('Math Solver',             'Step by step complex calculus solvers'),
('Web Scraping',            'AI-driven data extraction from websites'),
('Prompt Engineering',      'Optimizers for LLM input styling'),
('Code Review',             'Automated pull request review and bug spotting'),
('DevOps Automation',       'CI/CD pipeline monitors and fixers'),
('Infrastructure Monitoring','Server load and health predictive analysis');

-- AI AGENTS 
INSERT INTO AI_Agent (agent_name, description, developer_id, category_id, base_price, version, launch_date, status) VALUES
('BlogSmith',    'Writes high-quality blog posts',               1,  1,  29.99,  '1.0', '2024-01-01', 'Active'),
('PyHelper',     'Python script debugger',                       2,  2,  49.99,  '1.5', '2024-02-15', 'Active'),
('DataCruncher', 'Cleans and visualizes CSV files',              3,  3,  99.00,  '2.0', '2023-12-10', 'Active'),
('SupportBot',   '24/7 client ticket handler',                   4,  4,  39.99,  '1.0', '2024-06-01', 'Beta'),
('AdGenius',     'Creates Facebook and Insta ad copies',         5,  5,  19.99,  '1.1', '2024-03-20', 'Active'),
('LogoCraft',    'Vector logo designer',                         6,  6,  35.00,  '1.0', '2024-02-01', 'Active'),
('VoiceOverPro', 'Realistic voice synthesis',                    7,  7,  59.99,  '2.1', '2024-03-01', 'Active'),
('ClipCutter',   'Smart video shorts creator',                   8,  8,  79.99,  '1.0', '2024-04-10', 'Active'),
('RankBoost',    'Automated blog SEO auditor',                   9,  9,  45.00,  '1.2', '2024-05-12', 'Active'),
('PolyGlot',     'Realtime local language translator',          10, 10,  60.00,  '3.0', '2023-09-15', 'Active'),
('LegalScout',   'Scans NDAs for risk factors',                 11, 11, 150.00,  '1.0', '2024-07-01', 'Beta'),
('XRayVision',   'Identifies bone fractures in scans',          12, 12, 299.99,  '1.0', '2024-01-20', 'Active'),
('TrendTrader',  'Predicts crypto movements short-term',        13, 13, 199.99,  '4.2', '2024-02-28', 'Active'),
('ShieldWall',   'Real-time server log threat scanner',         14, 14, 125.00,  '2.0', '2024-03-15', 'Active'),
('ShopDesky',    'Generates shopify product reviews/tags',      15, 15,  14.99,  '1.0', '2024-04-01', 'Active'),
('CVScanner',    'Ranks applicant resumes accurately',          16, 16,  89.00,  '1.1', '2024-05-05', 'Active'),
('RouteMaster',  'Optimizes delivery truck routes',             17, 17, 110.00,  '1.0', '2024-06-18', 'Active'),
('TutorMe',      'Math learning bot for kids',                  18, 18,  25.00,  '1.0', '2024-02-10', 'Active'),
('NPCMind',      'Generates immersive gaming dialogue',         19, 19,  75.00,  '2.0', '2024-03-30', 'Active'),
('NullFixer',    'Removes duplicate records from DBs',          20, 20,  40.00,  '1.0', '2024-04-15', 'Active'),
('InstaPulse',   'Tracks trends and posts stories',             21, 21,  30.00,  '1.3', '2024-05-22', 'Active'),
('PropEval',     'Calculates housing market values',            22, 22,  85.00,  '1.0', '2024-06-11', 'Beta'),
('AgriEye',      'Satellite drone crop image analyst',          23, 23, 175.00,  '1.0', '2024-07-05', 'Active'),
('ArmScript',    'Calibrates robot assembly arms',              24, 24, 250.00,  '2.1', '2024-04-18', 'Active'),
('ReviewRadar',  'Aggregates and judges buyer mood',            25, 25,  20.00,  '1.0', '2024-05-01', 'Active'),
('BotBuilder',   'Drag and drop FAQ bot engine',                26, 26,  45.00,  '1.0', '2024-06-21', 'Active'),
('FraudSpotter', 'Flags suspicious CC transactions',            27, 27, 210.00,  '3.1', '2024-07-15', 'Active'),
('FoldAssist',   'Predicts simple protein molecule lines',      28, 28, 500.00,  '1.0', '2024-02-25', 'Active'),
('CloudSaver',   'Suggests idle server shutdowns',              29, 29,  65.00,  '1.0', '2024-03-12', 'Active'),
('Cally',        'Manages corporate zoom invites',              30, 30,  15.00,  '1.0', '2024-04-05', 'Active'),
('LeadStorm',    'Finds B2B contact emails automatically',      31, 31,  55.00,  '2.0', '2024-05-19', 'Active'),
('ScribeIt',     'Transcribes audio with punctuation',          32, 32,  35.00,  '1.5', '2024-06-01', 'Active'),
('LevoVoice',    'Convert e-books to podcasts',                 33, 33,  40.00,  '1.0', '2024-06-28', 'Active'),
('Graphify',     'Turns clean text summaries into piecharts',   34, 34,  25.00,  '1.0', '2024-07-02', 'Active'),
('CalcBot',      'Solves multi-variable integration steps',     35, 35,  10.00,  '1.0', '2024-03-01', 'Active'),
('ScrapeApe',    'Bypasses basic blocks to read data tables',   36, 36,  70.00,  '2.4', '2024-04-11', 'Active'),
('PromptDoctor', 'Rewrites short prompts for midjourney',       37, 37,  12.00,  '1.0', '2024-05-09', 'Active'),
('PRGuard',      'Scans github PRs for memory leaks',           38, 38,  95.00,  '1.1', '2024-06-15', 'Active'),
('DeployDash',   'Automates docker image pushes',               39, 39,  80.00,  '1.0', '2024-07-20', 'Inactive'),
('LoadLookout',  'Predicts website crash timeline under traffic',40,40, 115.00,  '2.0', '2024-05-25', 'Active');

-- CLIENTS 
INSERT INTO Client (first_name, last_name, email, company_name, country, join_date, account_type) VALUES
('Asad',     'Mehmood',   'asad@client.com',      'TechLahore',       'Pakistan',   '2024-01-10', 'Business'),
('Julia',    'Roberts',   'julia@gmail.com',       NULL,               'USA',        '2024-01-15', 'Individual'),
('Zayd',     'Malik',     'zayd@alpha.com',        'AlphaCorp',        'UAE',        '2024-01-22', 'Business'),
('Vikram',   'Rathore',   'vikram@tech.in',        'IndoSolutions',    'India',      '2024-02-01', 'Business'),
('Lucy',     'Heart',     'lucy@freelance.com',    NULL,               'UK',         '2024-02-12', 'Individual'),
('Bilal',    'Chaudhary', 'bilal@chaudhary.com',   'PunjabAgri',       'Pakistan',   '2024-02-20', 'Business'),
('Kevin',    'Mitnick',   'kevin@secure.com',      'MitnickSecurity',  'USA',        '2024-03-02', 'Business'),
('Sana',     'Mir',       'sana.mir@sports.pk',    NULL,               'Pakistan',   '2024-03-10', 'Individual'),
('Zhang',    'Wei',       'zhang@baidu.cn',        'BaiduCloud',       'China',      '2024-03-25', 'Business'),
('Hans',     'Muller',    'hans@muller.de',         'BerlinTech',       'Germany',    '2024-04-02', 'Business'),
('Amna',     'Sheikh',    'amna@sheikh.com',       'DesignsByAmna',    'Pakistan',   '2024-04-12', 'Individual'),
('Robert',   'Downey',    'robert@marvel.com',     'StarkEnt',         'USA',        '2024-04-20', 'Business'),
('Deepika',  'Padukone',  'deepika@bollywood.in',  NULL,               'India',      '2024-05-01', 'Individual'),
('Fahad',    'Mustafa',   'fahad@jeeto.pk',         'BigBangProd',      'Pakistan',   '2024-05-15', 'Business'),
('Clara',    'Oswald',    'clara@tardis.co.uk',    NULL,               'UK',         '2024-05-22', 'Individual'),
('Idris',    'Elba',      'idris@luther.com',      'GreenSprout',      'Ghana',      '2024-06-01', 'Business'),
('Tariq',    'Anwar',     'tariq@anwar.com',       'KHI Logistics',    'Pakistan',   '2024-06-08', 'Business'),
('Yusuf',    'Pathan',    'yusuf@cricket.in',      NULL,               'India',      '2024-06-15', 'Individual'),
('Satoshi',  'Nakamoto',  'satoshi@btc.org',       'BitcoinFound',     'Japan',      '2024-06-22', 'Business'),
('Marie',    'Curie',     'marie@radium.fr',       'ParisLab',         'France',     '2024-07-01', 'Business'),
('Haris',    'Rauf',      'haris@150kph.pk',       NULL,               'Pakistan',   '2024-07-10', 'Individual'),
('Tom',      'Cruise',    'tom@maverick.com',      'Skydance',         'USA',        '2024-07-18', 'Business'),
('Fatima',   'Bhutto',    'fatima@writers.pk',     NULL,               'Pakistan',   '2024-07-25', 'Individual'),
('Alex',     'Ferguson',  'alex@united.co.uk',     'RedDevils',        'UK',         '2024-08-01', 'Business'),
('Nisha',    'Patel',     'nisha@patel.in',         'MumbaiRetail',     'India',      '2024-08-08', 'Business'),
('Waqar',    'Younis',    'waqar@swing.pk',         'BurewalaExpress',  'Pakistan',   '2024-08-15', 'Business'),
('Bruce',    'Wayne',     'bruce@waynecorp.com',   'WayneEnterprises', 'USA',        '2024-08-22', 'Business'),
('Shin',     'Chan',      'shin@kasukabe.jp',      NULL,               'Japan',      '2024-09-01', 'Individual'),
('Zafar',    'Iqbal',     'zafar@iqbal.com',       'LahoreLabs',       'Pakistan',   '2024-09-10', 'Business'),
('Steve',    'Jobs',      'steve@apple.com',       'NextStep',         'USA',        '2024-09-15', 'Business'),
('Alia',     'Bhatt',     'alia@eternal.in',       NULL,               'India',      '2024-09-22', 'Individual'),
('Hamid',    'Mir',       'hamid@capitaltalk.pk',  'GeoNews',          'Pakistan',   '2024-10-01', 'Business'),
('Pedro',    'Pascal',    'pedro@mando.cl',         NULL,               'Chile',      '2024-10-08', 'Individual'),
('Leo',      'Messi',     'leo@inter.ar',           'LM10 Brands',      'Argentina',  '2024-10-15', 'Business'),
('Khadija',  'Rehman',    'khadija@rehman.pk',     NULL,               'Pakistan',   '2024-10-22', 'Individual'),
('Chris',    'Evans',     'chris@shield.com',      'BostonTheater',    'USA',        '2024-11-01', 'Business'),
('Zlatan',   'Ibra',      'zlatan@acm.se',          NULL,               'Sweden',     '2024-11-08', 'Individual'),
('Noman',    'Ali',       'noman@spin.pk',          'MultanAcademy',    'Pakistan',   '2024-11-15', 'Business'),
('Natasha',  'Romanoff',  'natasha@shield.gov',    'RedRoomTech',      'Russia',     '2024-11-22', 'Business'),
('Rizwan',   'Muhammad',  'rizwan@super.pk',        NULL,               'Pakistan',   '2024-11-29', 'Individual');

-- SUBSCRIPTION PLANS 
INSERT INTO Subscription_Plan (plan_name, price_multiplier, api_call_limit, support_level, duration_days) VALUES
('Basic',                  1.0,   1000,   'Email Only',           30),
('Pro',                    2.0,   5000,   'Email + Chat',         30),
('Enterprise',             3.5,  20000,   'Dedicated',            30),
('Basic Yearly',          10.0,  15000,   'Email Only',          365),
('Pro Yearly',            20.0,  75000,   'Email + Chat',        365),
('Enterprise Yearly',     35.0, 300000,   'Dedicated Support',   365),
('Developer Trial',        0.0,    100,   'Community Forum',       7),
('Startup Growth',         2.5,  12000,   'Chat Support',         30),
('Data Scientist Special', 4.0,  50000,   'Priority SLA',         30),
('Basic Plus',             1.2,   2000,   'Email Only',           30),
('Pro Plus',               2.2,   8000,   'Email + Chat',         30),
('Enterprise Plus',        4.0,  40000,   '24/7 Phone Support',   30),
('Quarterly Basic',        2.8,   4000,   'Email Only',           90),
('Quarterly Pro',          5.5,  20000,   'Email + Chat',         90),
('Quarterly Enterprise',   9.5,  80000,   'Dedicated Manager',    90),
('Bi-Annual Basic',        5.0,   8000,   'Email Only',          180),
('Bi-Annual Pro',         10.5,  45000,   'Email + Chat',        180),
('Bi-Annual Enterprise',  18.0, 180000,   'Dedicated Manager',   180),
('Gov Tier Standard',      1.5,   5000,   'Email Only',           30),
('Gov Tier High',          3.0,  25000,   '24/7 Dedicated',       30),
('Edu Basic',              0.5,   1500,   'Forum Support',        30),
('Edu Research',           1.5,  15000,   'Email + Chat',         90),
('SME Starter',            1.8,   6000,   'Email Only',           30),
('SME Professional',       2.8,  15000,   'Email + Chat',         30),
('Mega Enterprise',        5.0, 100000,   'Custom Dedicated',     30),
('Ultra Enterprise',       8.0, 250000,   'On-Premises Support',  30),
('Micro Trial',            0.1,    250,   'None',                  3),
('Weekend Pass',           0.3,    500,   'Email Only',            2),
('Weekly Pro',             0.7,   2000,   'Email + Chat',          7),
('Student Standard',       0.4,   2000,   'Forum Support',        30),
('Student Premium',        0.8,   6000,   'Email Support',        30),
('NGO Tier Free',          0.0,   5000,   'Community Forum',      30),
('NGO Tier Premium',       1.0,  15000,   'Email Support',        30),
('Crypto Exclusive',       3.0,  30000,   'Discord VIP Channel',  30),
('API Heavy User',         4.5,  75000,   'Slack Direct Line',    30),
('High Performance Plan',  5.5,  90000,   'Slack Direct Line',    30),
('AI Trainer Batch',       6.0, 120000,   'Priority SLA',         60),
('Beta Tester Plan',       0.1,    500,   'Bug Report Channel',   45),
('VIP Unlimited Lite',     5.0,  85000,   '24/7 Executive',       30),
('VIP Unlimited Ultra',   10.0, 500000,   'Full Technical Squad', 30);

-- SUBSCRIPTIONS 
INSERT INTO Subscription (client_id, agent_id, plan_id, start_date, end_date, status, auto_renew) VALUES
(1,  1,  1,  '2024-02-01', '2024-03-03', 'Expired',   FALSE),
(2,  2,  2,  '2024-02-15', '2024-03-16', 'Expired',   TRUE),
(3,  3,  3,  '2024-03-01', '2024-03-31', 'Expired',   TRUE),
(4,  4,  2,  '2024-06-01', '2024-07-01', 'Active',    TRUE),
(5,  5,  1,  '2024-04-10', '2024-05-10', 'Expired',   FALSE),
(1,  1,  2,  '2024-03-05', '2024-04-04', 'Expired',   TRUE),
(6,  3,  8,  '2024-02-22', '2024-03-24', 'Expired',   TRUE),
(7,  14, 3,  '2024-03-20', '2024-04-19', 'Expired',   TRUE),
(8,  20, 10, '2024-04-20', '2024-05-20', 'Expired',   TRUE),
(9,  2,  6,  '2024-04-01', '2025-04-01', 'Active',    TRUE),
(10, 10, 15, '2024-04-05', '2024-07-04', 'Expired',   FALSE),
(11, 6,  1,  '2024-04-15', '2024-05-15', 'Expired',   TRUE),
(12, 38, 3,  '2024-06-20', '2024-07-20', 'Active',    TRUE),
(13, 7,  2,  '2024-05-05', '2024-06-04', 'Active',    FALSE),
(14, 8,  14, '2024-05-20', '2024-08-18', 'Active',    TRUE),
(15, 33, 31, '2024-06-01', '2024-07-01', 'Active',    TRUE),
(16, 16, 24, '2024-06-05', '2024-07-05', 'Active',    TRUE),
(17, 17, 12, '2024-06-20', '2024-07-20', 'Active',    FALSE),
(18, 5,  28, '2024-06-16', '2024-06-18', 'Expired',   FALSE),
(19, 13, 34, '2024-06-25', '2024-07-25', 'Active',    TRUE),
-- FIX: subscription 20 payment failed so status = Cancelled
(20, 28, 26, '2024-07-02', '2024-08-01', 'Cancelled', TRUE),
(21, 23, 9,  '2024-07-11', '2024-08-10', 'Active',    TRUE),
(22, 22, 7,  '2024-06-12', '2024-06-19', 'Expired',   FALSE),
(23, 23, 3,  '2024-07-06', '2024-08-05', 'Active',    TRUE),
(24, 40, 36, '2024-05-26', '2024-06-25', 'Active',    TRUE),
(25, 15, 23, '2024-08-10', '2024-09-09', 'Active',    TRUE),
(26, 2,  2,  '2024-08-16', '2024-09-15', 'Active',    TRUE),
-- FIX: subscription 27 payment failed so status = Cancelled
(27, 27, 12, '2024-07-16', '2024-08-15', 'Cancelled', TRUE),
(28, 18, 30, '2024-09-02', '2024-10-02', 'Active',    FALSE),
(29, 3,  25, '2024-09-11', '2024-10-11', 'Active',    TRUE),
(30, 29, 11, '2024-09-16', '2024-10-16', 'Active',    TRUE),
(31, 21, 1,  '2024-09-23', '2024-10-23', 'Active',    TRUE),
(32, 9,  13, '2024-10-02', '2025-01-02', 'Active',    TRUE),
(33, 37, 27, '2024-10-09', '2024-10-12', 'Expired',   FALSE),
(34, 31, 35, '2024-10-16', '2024-11-15', 'Active',    TRUE),
(35, 1,  31, '2024-10-23', '2024-11-23', 'Active',    TRUE),
(36, 36, 2,  '2024-11-02', '2024-12-02', 'Active',    TRUE),
-- FIX: subscription 37 payment failed so status = Cancelled
(37, 4,  8,  '2024-11-09', '2024-12-09', 'Cancelled', FALSE),
(38, 2,  5,  '2024-11-16', '2025-11-16', 'Active',    TRUE),
(39, 14, 39, '2024-11-23', '2024-12-23', 'Cancelled', FALSE),
(40, 32, 2,  '2024-12-01', '2024-12-31', 'Active',    TRUE);

-- PAYMENTS 
INSERT INTO Payment (subscription_id, amount, payment_date, payment_method, status, transaction_id) VALUES
(1,  29.99,   '2024-02-01', 'Credit Card',  'Completed', 'TXN001'),
(2,  99.98,   '2024-02-15', 'PayPal',       'Completed', 'TXN002'),
(3,  346.50,  '2024-03-01', 'Bank Transfer','Completed', 'TXN003'),
(4,  79.98,   '2024-06-01', 'Credit Card',  'Completed', 'TXN004'),
(5,  19.99,   '2024-04-10', 'PayPal',       'Completed', 'TXN005'),
(6,  59.98,   '2024-03-05', 'Credit Card',  'Completed', 'TXN006'),
(7,  247.50,  '2024-02-22', 'Stripe',       'Completed', 'TXN007'),
(8,  437.50,  '2024-03-20', 'Bank Transfer','Completed', 'TXN008'),
(9,  48.00,   '2024-04-20', 'Credit Card',  'Completed', 'TXN009'),
(10, 999.80,  '2024-04-01', 'Crypto',       'Completed', 'TXN010'),
(11, 570.00,  '2024-04-05', 'Credit Card',  'Completed', 'TXN011'),
(12, 35.00,   '2024-04-15', 'PayPal',       'Completed', 'TXN012'),
(13, 285.00,  '2024-06-20', 'Stripe',       'Completed', 'TXN013'),
(14, 119.98,  '2024-05-05', 'Credit Card',  'Completed', 'TXN014'),
(15, 439.95,  '2024-05-20', 'Bank Transfer','Completed', 'TXN015'),
(16, 32.00,   '2024-06-01', 'PayPal',       'Completed', 'TXN016'),
(17, 213.60,  '2024-06-05', 'Credit Card',  'Completed', 'TXN017'),
(18, 440.00,  '2024-06-20', 'Crypto',       'Completed', 'TXN018'),
(19, 9.00,    '2024-06-16', 'Credit Card',  'Completed', 'TXN019'),
-- FIX: TXN020 Failed — subscription 20 is Cancelled (consistent)
(20, 25.00,   '2024-06-25', 'PayPal',       'Failed',    'TXN020'),
(21, 225.00,  '2024-07-02', 'Stripe',       'Completed', 'TXN021'),
(22, 700.00,  '2024-07-11', 'Bank Transfer','Completed', 'TXN022'),
-- FIX: TXN023 amount was 0.00 — corrected to realistic amount
(23, 612.50,  '2024-06-12', 'Credit Card',  'Completed', 'TXN023'),
(24, 612.50,  '2024-07-06', 'Credit Card',  'Completed', 'TXN024'),
(25, 414.00,  '2024-05-26', 'PayPal',       'Completed', 'TXN025'),
(26, 34.48,   '2024-08-10', 'Stripe',       'Completed', 'TXN026'),
(27, 99.98,   '2024-08-16', 'Credit Card',  'Completed', 'TXN027'),
-- FIX: TXN028 Failed — subscription 27 is Cancelled (consistent)
(28, 840.00,  '2024-07-16', 'Bank Transfer','Failed',    'TXN028'),
(29, 10.00,   '2024-09-02', 'PayPal',       'Completed', 'TXN029'),
(30, 247.50,  '2024-09-11', 'Credit Card',  'Completed', 'TXN030'),
(31, 260.00,  '2024-09-16', 'Crypto',       'Completed', 'TXN031'),
(32, 30.00,   '2024-09-23', 'Stripe',       'Completed', 'TXN032'),
(33, 126.00,  '2024-10-02', 'Credit Card',  'Completed', 'TXN033'),
-- FIX: TXN034 amount was 1.20 — corrected to realistic amount
(34, 19.99,   '2024-10-09', 'PayPal',       'Completed', 'TXN034'),
(35, 247.50,  '2024-10-16', 'Bank Transfer','Completed', 'TXN035'),
(36, 23.99,   '2024-10-23', 'Credit Card',  'Completed', 'TXN036'),
-- FIX: TXN037 Failed — subscription 37 is Cancelled (consistent)
(37, 140.00,  '2024-11-02', 'PayPal',       'Failed',    'TXN037'),
(38, 99.98,   '2024-11-09', 'Stripe',       'Completed', 'TXN038'),
(39, 999.80,  '2024-11-16', 'Credit Card',  'Completed', 'TXN039'),
(40, 1150.00, '2024-11-23', 'Bank Transfer','Completed', 'TXN040');

-- REVIEWS 
INSERT INTO Review (client_id, agent_id, rating, comment, review_date) VALUES
(1,  1,  5, 'Amazing blog generation tool! Saved me hours.',             '2024-03-01'),
(2,  2,  4, 'Very helpful debugger, but sometimes misses niche bugs.',   '2024-03-10'),
(3,  3,  5, 'Flawless data visualization capability.',                   '2024-03-25'),
(4,  4,  3, 'Response time could be slightly faster on tickets.',        '2024-06-15'),
(5,  5,  5, 'Super high conversion rate copies generated.',              '2024-05-01'),
(6,  3,  4, 'Good cleaning speed.',                                      '2024-03-15'),
(7,  14, 5, 'Excellent logging and thread detection.',                   '2024-04-05'),
(8,  20, 4, 'Deletes duplicate lines nicely.',                           '2024-05-10'),
(9,  2,  5, 'Outstanding deep support.',                                 '2024-05-20'),
(10, 10, 4, 'Accurate translation, highly satisfied.',                   '2024-06-01'),
(11, 6,  2, 'Design templates are somewhat repetitive.',                 '2024-05-02'),
(12, 38, 5, 'Saves us from leaking severe database memory!',             '2024-07-05'),
(13, 7,  4, 'Voice sounds incredibly real.',                             '2024-06-02'),
(14, 8,  3, 'Good shorts maker, rendering takes time though.',           '2024-07-01'),
(15, 33, 5, 'Turned my ebook into audio seamlessly.',                    '2024-06-15'),
(16, 16, 4, 'Great resume filtering logic.',                             '2024-06-25'),
(17, 17, 5, 'Saves us 15% fuel cost on routing.',                        '2024-07-10'),
(18, 5,  4, 'Nice content structure.',                                   '2024-06-17'),
(19, 13, 5, 'Great crypto prediction accuracy!',                         '2024-07-20'),
(20, 28, 4, 'Very accurate layout predictions.',                         '2024-07-15'),
(21, 23, 5, 'Highly accurate crop scanning data.',                       '2024-07-30'),
(22, 22, 3, 'Decent values, sometimes high predictions.',                '2024-06-18'),
(23, 23, 4, 'Good mapping interfaces.',                                  '2024-07-25'),
(24, 40, 5, 'Spot on server crash calculation.',                         '2024-06-15'),
(25, 15, 4, 'Decent product descriptions produced.',                     '2024-08-25'),
(26, 2,  5, 'Love the swift support updates.',                           '2024-09-01'),
(27, 27, 5, 'Flags fraudulent transactions instantly.',                  '2024-08-10'),
(28, 18, 4, 'My kids love practicing math here.',                        '2024-09-20'),
(29, 3,  5, 'Brilliant dashboards.',                                     '2024-09-30'),
(30, 29, 4, 'Good automated server manager.',                            '2024-10-01'),
(31, 21, 3, 'Instagram scripts are just fine.',                          '2024-10-10'),
(32, 9,  5, 'Top notch audit tool for SEO structure.',                   '2024-11-01'),
(33, 37, 2, 'Prompts generated are too wordy.',                          '2024-10-11'),
(34, 31, 4, 'Found useful active business emails.',                      '2024-11-05'),
(35, 1,  5, 'Superb marketing assistant.',                               '2024-11-15'),
(36, 36, 4, 'Scrapes tables effortlessly without blocking.',             '2024-11-20'),
(37, 4,  3, 'Okay standard customer responses.',                         '2024-11-25'),
(38, 2,  5, 'Saved our coding pipeline team a lot of debugging.',        '2024-12-01'),
(39, 14, 1, 'Crashed my visual code terminal workspace.',                '2024-12-05'),
(40, 32, 5, 'Perfect interview and seminar audio text transcript.',      '2024-12-10');

-- USAGE LOGS
INSERT INTO Usage_Log (subscription_id, usage_date, api_calls_made, tokens_consumed, response_time_ms) VALUES
(1,  '2024-02-05', 150,  45000,   450),
(2,  '2024-02-20', 340,  98000,   620),
(3,  '2024-03-05', 1200, 500000,  1100),
(4,  '2024-06-05', 80,   12000,   310),
(5,  '2024-04-12', 210,  63000,   400),
(6,  '2024-03-10', 450,  125000,  500),
(7,  '2024-03-01', 980,  410000,  950),
(8,  '2024-03-25', 1500, 750000,  1200),
(9,  '2024-04-25', 110,  35000,   380),
(10, '2024-04-10', 5000, 2500000, 1500),
(11, '2024-04-20', 2300, 1150000, 850),
(12, '2024-04-18', 95,   22000,   290),
(13, '2024-06-22', 1700, 890000,  1050),
(14, '2024-05-10', 400,  180000,  480),
(15, '2024-05-28', 3100, 1550000, 1350),
(16, '2024-06-02', 150,  45000,   320),
(17, '2024-06-10', 850,  340000,  720),
(18, '2024-06-25', 4000, 2100000, 1600),
(19, '2024-06-17', 50,   10000,   250),
(20, '2024-06-28', 120,  31000,   410),
(21, '2024-07-05', 1350, 620000,  980),
(22, '2024-07-15', 2400, 1200000, 1150),
(23, '2024-06-15', 30,   5000,    210),
(24, '2024-07-12', 1900, 950000,  1020),
(25, '2024-06-01', 800,  390000,  680),
(26, '2024-08-12', 250,  75000,   390),
(27, '2024-08-20', 670,  230000,  540),
(28, '2024-07-22', 2900, 1450000, 1250),
(29, '2024-09-05', 180,  54000,   330),
(30, '2024-09-15', 1100, 520000,  890),
(31, '2024-09-20', 1600, 800000,  920),
(32, '2024-09-28', 350,  105000,  430),
(33, '2024-10-05', 2150, 1075000, 1110),
(34, '2024-10-10', 40,   8000,    260),
(35, '2024-10-20', 1250, 590000,  870),
(36, '2024-10-28', 310,  93000,   460),
(37, '2024-11-05', 750,  320000,  640),
(38, '2024-11-12', 550,  210000,  510),
(39, '2024-11-20', 3300, 1650000, 1400),
(40, '2024-11-25', 180,  55000,   360);

-- CAPABILITIES 
INSERT INTO Capability (capability_name, description) VALUES
('Text Generation',     'Generates structural natural language text strings'),
('Syntax Parsing',      'Parses structural programming syntax loops'),
('CSV Processing',      'Processes raw data cell formatting directly'),
('Conversation Routing','Routes support dialogue strings intelligently'),
('Ad Copywriting',      'Drafts punchy visual ad copies'),
('Vector Rendering',    'Creates paths and curves for visual formats'),
('Waveform Synthesis',  'Generates fluid high-frequency vocal audios'),
('H264 Encoding',       'Assembles and cuts raw temporal video assets'),
('HTML Auditing',       'Scans websites for markup semantic properties'),
('Token Mapping',       'Translates text vectors into cross-lingual words'),
('Regex Parsing',       'Matches patterns inside formal text documents'),
('Pixel Profiling',     'Identifies standard shading metrics in medical matrices'),
('Matrix Projection',   'Executes multi-step standard predictive calculations'),
('Log Interception',    'Tracks system security pipelines for variations'),
('Meta Tagging',        'Produces accurate descriptive tags for catalogues'),
('NLP Screening',       'Scores words against specific resume patterns'),
('Node Optimization',   'Finds shortest graphical routes in network paths'),
('Equation Reduction',  'Breaks down multi-variable calculus equations'),
('Graph Generation',    'Converts unstructured data into node configurations'),
('Array Scrubbing',     'Cleans missing parameters from internal tables'),
('API Hooking',         'Maintains third party social publishing connections'),
('Trend Mapping',       'Graphs structural macro asset changes'),
('GIS Processing',      'Reads global geographic positioning system metrics'),
('IK Calibration',      'Calculates exact geometric arm axis coordinates'),
('Lexicon Scoring',     'Judges mood and feedback polarity indicators'),
('JSON Parsing',        'Generates flexible hierarchical web structures'),
('Anomaly Alerting',    'Flags single parameter deviations inside data fields'),
('Helix Modeling',      'Maps potential chemical protein chain configurations'),
('Cron Management',     'Manages cloud engine uptime instructions automatically'),
('OAuth Integration',   'Connects login frameworks safely with calendar APIs'),
('Scrape Tunneling',    'Extracts direct layout structures through proxy layers'),
('Audio Transcription', 'Translates voice notes to literal text formats'),
('Voice Modulation',    'Adjusts pitch and tone parameters for sound engines'),
('Plot Generation',     'Creates dynamic SVG dashboard visual components'),
('Calculus Resolving',  'Runs step-by-step limits and integration steps'),
('Proxy Shuffling',     'Alternates connection endpoints to prevent browser drops'),
('Context Styling',     'Injects optimal formatting strings to system commands'),
('Leak Monitoring',     'Tracks RAM memory allocations in runtime applications'),
('Docker Orchestration','Triggers automated container environment updates'),
('Stress Forecasting',  'Calculates system threshold failures under heavy stress');

-- AGENT_CAPABILITY 
INSERT INTO Agent_Capability (agent_id, capability_id) VALUES
(1, 1),  (1, 5),
(2, 2),  (2, 38),
(3, 3),  (3, 34),
(4, 4),  (4, 26),
(5, 5),  (5, 37),
(6, 6),
(7, 7),  (7, 33),
(8, 8),
(9, 9),  (9, 31),
(10, 10),(10, 32),
(11, 11),
(12, 12),
(13, 13),
(14, 14),(14, 39),
(15, 15),
(16, 16),
(17, 17),
(18, 18),(18, 35),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25),
(26, 26),
(27, 27),
(28, 28),
(29, 29),
(30, 30),
-- Agents 31-40 
(31, 31),
(32, 32),
(33, 33),
(34, 34),
(35, 35),
(36, 36),
(37, 37),
(38, 38),
(39, 39),
(40, 40);




-- Q1: Show all Active AI Agents with their price
SELECT agent_name, base_price, status
FROM AI_Agent
WHERE status = 'Active';

-- Q2: Count of agents per developer (including developers with zero agents)
SELECT d.first_name, d.last_name, COUNT(a.agent_id) AS total_agents
FROM Developer d
LEFT JOIN AI_Agent a ON d.developer_id = a.developer_id
GROUP BY d.developer_id, d.first_name, d.last_name;

-- Q3: Average rating per agent
SELECT a.agent_name, ROUND(AVG(r.rating), 2) AS avg_rating
FROM AI_Agent a
JOIN Review r ON a.agent_id = r.agent_id
GROUP BY a.agent_id, a.agent_name;

-- Q4: Total revenue from completed payments
SELECT SUM(amount) AS total_revenue
FROM Payment
WHERE status = 'Completed';

-- Q5: Clients who subscribed to the Enterprise plan
SELECT c.first_name, c.last_name, sp.plan_name
FROM Client c
JOIN Subscription s ON c.client_id = s.client_id
JOIN Subscription_Plan sp ON s.plan_id = sp.plan_id
WHERE sp.plan_name = 'Enterprise';

-- Q6: Top rated agent (highest average rating)
SELECT a.agent_name, ROUND(AVG(r.rating), 2) AS avg_rating
FROM AI_Agent a
JOIN Review r ON a.agent_id = r.agent_id
GROUP BY a.agent_id, a.agent_name
ORDER BY avg_rating DESC
LIMIT 1;

-- Q7: All developers from Pakistan
SELECT first_name, last_name, email
FROM Developer
WHERE country = 'Pakistan';

-- Q8: Active subscriptions expiring this month
SELECT subscription_id, start_date, end_date, status
FROM Subscription
WHERE status = 'Active'
  AND MONTH(end_date) = MONTH(CURDATE())
  AND YEAR(end_date)  = YEAR(CURDATE());

-- Q9: Number of agents per category (including empty categories)
SELECT c.category_name, COUNT(a.agent_id) AS agent_count
FROM Category c
LEFT JOIN AI_Agent a ON c.category_id = a.category_id
GROUP BY c.category_id, c.category_name;

-- Q10: Clients who have never written a review
SELECT c.first_name, c.last_name, c.email
FROM Client c
WHERE c.client_id NOT IN (
    SELECT client_id FROM Review WHERE client_id IS NOT NULL
);
