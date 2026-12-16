CREATE TABLE roles (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    permission_name VARCHAR(150) NOT NULL,
    permission_code VARCHAR(150) NOT NULL UNIQUE,
    module_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    role_id BIGINT NOT NULL,
    permission_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_code VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    mobile VARCHAR(20) UNIQUE,
    password_hash TEXT NOT NULL,

    role_id BIGINT NOT NULL,

    status ENUM('ACTIVE', 'INACTIVE', 'BLOCKED') DEFAULT 'ACTIVE',

    is_active BOOLEAN DEFAULT TRUE,
    is_deleted BOOLEAN DEFAULT FALSE,

    is_email_verified BOOLEAN DEFAULT FALSE,

    last_login TIMESTAMP NULL,

    created_by BIGINT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE admin_profiles (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL UNIQUE,
    full_name VARCHAR(150) NOT NULL,
    employee_code VARCHAR(100) UNIQUE,
    designation VARCHAR(150),
    profile_image TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE editor_profiles (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    full_name VARCHAR(150),
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    dob DATE,
    profile_image TEXT,
    bio TEXT,
    alternate_mobile VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    pincode VARCHAR(20),
    employee_code VARCHAR(100) UNIQUE,
    designation VARCHAR(150),
    joining_date DATE,
    experience_years INT DEFAULT 0,
    linkedin_url TEXT,
    twitter_url TEXT,
    specialization VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE journalist_profiles (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    full_name VARCHAR(150),
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    dob DATE,
    profile_image TEXT,
    bio TEXT,
    alternate_mobile VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    pincode VARCHAR(20),
    employee_code VARCHAR(100) UNIQUE,
    designation VARCHAR(150),
    joining_date DATE,
    experience_years INT DEFAULT 0,
    linkedin_url TEXT,
    twitter_url TEXT,
    portfolio_url TEXT,
    specialization VARCHAR(255),
    writing_languages VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public_user_profiles (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    user_id BIGINT NOT NULL UNIQUE,
    full_name VARCHAR(150) NOT NULL,
    profile_image TEXT,
    dob DATE,
    gender ENUM('MALE', 'FEMALE', 'OTHER'),
    preferences JSON,
    interests JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    category_name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) NOT NULL UNIQUE,

    description TEXT,

    parent_category_id BIGINT NULL,

    display_order INT DEFAULT 0,

    is_active BOOLEAN DEFAULT TRUE,

    created_by BIGINT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_categories (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY uniq_user_role_category (user_id, role_id, category_id)
);

CREATE TABLE articles (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,

    short_description TEXT,
    content LONGTEXT NOT NULL,

    key_points JSON NULL,
    youtube_url TEXT NULL,

    featured_image TEXT,

    category_id BIGINT NOT NULL,
    created_by BIGINT NOT NULL,

    assigned_editor_id BIGINT NULL,

    current_status ENUM(
        'ADMIN_DRAFT',
        'JOURNALIST_DRAFT',
        'EDITOR_PENDING',
        'UNDER_REVIEW',
        'EDITOR_CHANGES_REQUESTED',
        'ADMIN_REVIEW',
        'CHANGES_REQUESTED',
        'APPROVED',
        'PUBLISHED',
        'UNPUBLISHED',
        'ARCHIVED',
        'REJECTED'
    ) DEFAULT 'JOURNALIST_DRAFT',

    revision_count INT DEFAULT 0,

    is_locked BOOLEAN DEFAULT FALSE,
    locked_by BIGINT NULL,
    locked_at TIMESTAMP NULL,

    publish_start_date DATETIME NULL,
    publish_end_date DATETIME NULL,

    published_by BIGINT NULL,
    published_at TIMESTAMP NULL,

    is_featured BOOLEAN DEFAULT FALSE,
    featured_at TIMESTAMP NULL,

    view_count BIGINT DEFAULT 0,

    is_deleted BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    KEY idx_articles_status (current_status),
    KEY idx_articles_category (category_id),
    KEY idx_articles_created_by (created_by),
    KEY idx_articles_assigned_editor (assigned_editor_id),
    KEY idx_articles_publish_start (publish_start_date),
    KEY idx_articles_publish_end (publish_end_date),
    KEY idx_articles_views (view_count)
);

CREATE TABLE article_status_logs (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    article_id BIGINT NOT NULL,
    old_status VARCHAR(50) NULL,
    new_status VARCHAR(50) NOT NULL,
    changed_by BIGINT NOT NULL,
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    KEY idx_asl_article (article_id),
    KEY idx_asl_created_at (created_at)
);

CREATE TABLE article_assignments (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    article_id BIGINT NOT NULL,
    assigned_from BIGINT NOT NULL,
    assigned_to BIGINT NOT NULL,
    assigned_role ENUM('EDITOR','ADMIN') NOT NULL,
    assignment_status ENUM('ACTIVE','REASSIGNED','COMPLETED') DEFAULT 'ACTIVE',
    comments TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    KEY idx_aa_article (article_id),
    KEY idx_aa_assigned_to (assigned_to),
    KEY idx_aa_status (assignment_status)
);

CREATE TABLE article_comments (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    article_id BIGINT NOT NULL,
    commented_by BIGINT NOT NULL,
    comment_type ENUM('EDITOR_NOTE','ADMIN_REJECTION','INTERNAL') DEFAULT 'INTERNAL',
    comment TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    KEY idx_ac_article (article_id),
    KEY idx_ac_created_at (created_at)
);

CREATE TABLE article_versions (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    article_id BIGINT NOT NULL,
    title VARCHAR(255) NOT NULL,
    content LONGTEXT NOT NULL,
    saved_by BIGINT NOT NULL,
    version_number INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uniq_article_version (article_id, version_number),
    KEY idx_av_article (article_id)
);

CREATE TABLE article_likes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    article_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uniq_article_user_like (article_id, user_id),
    KEY idx_al_article (article_id),
    KEY idx_al_user (user_id),
    KEY idx_al_created_at (created_at)
);

CREATE TABLE article_dislikes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    article_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uniq_article_user_dislike (article_id, user_id),
    KEY idx_adl_article (article_id),
    KEY idx_adl_user (user_id),
    KEY idx_adl_created_at (created_at)
);

CREATE TABLE article_bookmarks (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    article_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uniq_article_user_bookmark (article_id, user_id),
    KEY idx_ab_article (article_id),
    KEY idx_ab_user (user_id),
    KEY idx_ab_created_at (created_at)
);

CREATE TABLE audit_logs (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    module_name VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_id BIGINT NOT NULL,
    action ENUM('CREATE','UPDATE','DELETE','TOGGLE_ACTIVE') NOT NULL,
    performed_by BIGINT NOT NULL,
    old_data JSON NULL,
    new_data JSON NULL,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    KEY idx_audit_module (module_name),
    KEY idx_audit_entity (entity_type, entity_id),
    KEY idx_audit_performed_at (performed_at)
);

CREATE TABLE headlines (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    link_type ENUM('ARTICLE','CUSTOM_URL') NOT NULL,
    article_id BIGINT NULL,
    custom_url VARCHAR(500) NULL,
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    start_date DATETIME NULL,
    end_date DATETIME NULL,
    created_by BIGINT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_headlines_active (is_active),
    KEY idx_headlines_order (display_order),
    KEY idx_headlines_start (start_date),
    KEY idx_headlines_end (end_date)
);

CREATE TABLE polls (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    question VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATETIME NULL,
    end_date DATETIME NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_by BIGINT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE poll_options (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    poll_id BIGINT NOT NULL,
    option_text VARCHAR(255) NOT NULL,
    vote_count BIGINT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    KEY idx_po_poll (poll_id)
);

CREATE TABLE poll_votes (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    poll_id BIGINT NOT NULL,
    option_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    ip_address VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uniq_poll_user (poll_id, user_id),
    KEY idx_pv_poll (poll_id),
    KEY idx_pv_option (option_id),
    KEY idx_pv_created_at (created_at)
);

CREATE TABLE seo_keywords (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    keyword VARCHAR(255) NOT NULL UNIQUE,
    search_volume INT NULL,
    priority INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE article_seo_keywords (
    article_id BIGINT NOT NULL,
    keyword_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (article_id, keyword_id),
    KEY idx_ask_keyword (keyword_id)
);

CREATE TABLE advertisements (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NULL,
    kind ENUM('ADVERTISEMENT','BANNER') NOT NULL DEFAULT 'ADVERTISEMENT',
    ad_type ENUM('IMAGE','VIDEO') NOT NULL DEFAULT 'IMAGE',
    file_path TEXT NOT NULL,
    link_url TEXT NULL,
    location ENUM('LEFT_SIDEBAR','RIGHT_SIDEBAR') NOT NULL DEFAULT 'RIGHT_SIDEBAR',
    start_date DATETIME NULL,
    end_date DATETIME NULL,
    is_active BOOLEAN DEFAULT TRUE,
    display_order INT DEFAULT 0,
    created_by BIGINT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_ad_kind (kind),
    KEY idx_ad_location (location),
    KEY idx_ad_active (is_active),
    KEY idx_ad_start (start_date),
    KEY idx_ad_end (end_date)
);

CREATE TABLE epaper_editions (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    edition_date DATE NOT NULL,
    edition_name VARCHAR(120) NULL,
    description TEXT NULL,
    cover_image TEXT NULL,
    pdf_path TEXT NULL,
    total_pages INT DEFAULT 0,
    start_date DATETIME NULL,
    end_date DATETIME NULL,
    is_active BOOLEAN DEFAULT TRUE,
    view_count BIGINT DEFAULT 0,
    download_count BIGINT DEFAULT 0,
    is_deleted BOOLEAN DEFAULT FALSE,
    created_by BIGINT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    KEY idx_epaper_date (edition_date),
    KEY idx_epaper_active (is_active),
    KEY idx_epaper_start (start_date),
    KEY idx_epaper_end (end_date),
    KEY idx_epaper_deleted (is_deleted)
);

CREATE TABLE epaper_pages (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    edition_id BIGINT NOT NULL,
    page_number INT NOT NULL,
    image_path TEXT NOT NULL,
    section_title VARCHAR(150) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uniq_epaper_edition_page (edition_id, page_number),
    KEY idx_epaper_pages_edition (edition_id)
);

CREATE TABLE epaper_bookmarks (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    edition_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uniq_epaper_user_bookmark (edition_id, user_id),
    KEY idx_eb_edition (edition_id),
    KEY idx_eb_user (user_id)
);
