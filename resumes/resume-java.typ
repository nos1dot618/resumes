// Role: Software Engineer - Java, Spring Boot and Microservices (IS&T), Apple
// Job:  https://jobs.apple.com/en-us/details/200677836-1052

#import "/template/lib.typ": *
#import "/resumes/sections.typ": *

#show: resume.with(
  top-margin: 0.45in,
  personal-info-font-size: 9.2pt,
  author-position: center,
  personal-info-position: center,
  author-name: "Lakshay Chauhan",
  phone: "(+91) 99114 30026",
  email: "lakshay@9th.fun",
  website: "9th.fun",
  linkedin-user-id: "nos1dot618",
  github-username: "nos1dot618",
)

#work-experience-section(backend: true)

#custom-title("Projects")[
  #project-heading(
    "Quorum — Distributed Key-Value Store",
    "https://gitlab.com/ninthcircle/quorum",
    datetime(year: 2026, month: 1, day: 1),
    datetime(year: 2026, month: 3, day: 1),
  )[
    - _*Key Skills:* Java, Distributed Systems, Raft, Concurrency, RPC over HTTP, JUnit 5, Maven_
    - Implemented the Raft consensus algorithm in Java, covering randomized leader election, log replication, and majority-based commits, and tested it with JUnit 5 on an in-memory three-node cluster.
    - Designed transport, log storage, and state machine as separate interfaces, with interchangeable in-memory and disk-backed implementations; serialized node state changes through an `ExecutorService`.
  ]

  #project-heading(
    "JDBC Transaction-Based Distributed Lock",
    "https://gitlab.com/ninthcircle/transaction-lock-java",
    datetime(year: 2026, month: 2, day: 1),
    datetime(year: 2026, month: 3, day: 1),
  )[
    - _*Key Skills:* Java, JDBC, SQL Server, Transactions, Row-Level Locking, Multithreading_
    - Built a lock on JDBC transactions and row-level locks that coordinates threads, processes, and app instances.
    - Wrote a 20-thread contention test that allocates sequence ranges under the lock to expose duplicates.
  ]

  #project-heading(
    "Java Inventory — Developer Toolkit for Java Projects",
    "https://github.com/nos1dot618/java-inventory",
    datetime(year: 2025, month: 12, day: 1),
    datetime(year: 2026, month: 9, day: 1),
  )[
    - _*Key Skills:* Java, Python, Checkstyle, REST APIs, Static Analysis, Maven, GitHub Actions (CI)_
    - Developed custom Checkstyle checks that inventory REST endpoints and methods from Java syntax trees.
    - Built a changed-line linter and a GitHub Actions pipeline packaging it for Linux, Windows, and macOS.
  ]
]

#custom-title("Open Source Contribution")[
  Merged pull requests in #strong(underline(link("https://github.com/microsoft/mssql-rs", "microsoft/mssql-rs"))) (SQL Server driver: bulk-copy timeout fix, SQL scanner tests), #strong(underline(link("https://github.com/cloudflare/workers-rs", "cloudflare/workers-rs"))) (HTTP content-length fix), and #strong(underline(link("https://github.com/nushell/nushell", "nushell"))). More: #strong(underline(link("https://osc.9th.fun", "osc.9th.fun"))).
]

#custom-title("Technical Skills")[
  #skills()[
    - *Languages:* Java, Python, SQL, Go, Rust, C, C++, JavaScript, Kotlin, Bash
    - *Backend \& APIs:* REST APIs, gRPC, JDBC, JUnit 5, Jackson, Apache Lucene, Django
    - *Databases:* PostgreSQL, Microsoft SQL Server, MongoDB, Elasticsearch, SQLite
    - *JVM Performance:* Java Flight Recorder (JFR), JDK Mission Control (JMC), VisualVM, Eclipse MAT
    - *Tools \& Platforms:* Maven, Gradle, Git, Docker, GitHub Actions (CI), Google Cloud Platform (GCP), Linux
    - *Core Concepts:* Data Structures \& Algorithms, OOP, Design Patterns, Distributed Systems, Concurrency
  ]
]

#education-section()

#awards-section(include-projects-brief: false)
