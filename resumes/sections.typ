#import "/template/lib.typ": *

#let list-section(body) = {
  if body != [] {
    set par(leading: 0.6em)
    set list(
      body-indent: 0.1em,
      indent: 0em,
    )
    body
  }
}

#let education-section() = [
  #custom-title("Education")[
    #education-heading(
      "Indraprastha Institute of Information Technology (IIIT) Delhi",
      "Delhi, India",
      "Bachelor of Technology",
      "Computer Science and Engineering",
      datetime(year: 2021, month: 7, day: 1),
      datetime(year: 2025, month: 6, day: 1),
    )[]
  ]
]

// Set `backend` to true for Java/backend roles: it adds more ZL Technologies detail.
// Set `systems` to true for kernel/debugging roles: it adds more diagnostics and eBPF detail.
#let work-experience-section(backend: false, systems: false) = [
  #custom-title("Work Experience")[
    #work-heading(
      "Member of Technical Staff",
      [ZL Technologies, Inc | #link("https://www.zlti.com", "Website")],
      "Hyderabad, India",
      datetime(year: 2025, month: 7, day: 1),
      "Present",
    )[
      - Designed and implemented distributed task synchronization and bulk parallel processing in Java across clustered analytics workloads, more than doubling throughput.
      #if backend [
        - Optimized JVM performance and memory use by resolving execution bottlenecks and excessive heap allocations with VisualVM, Eclipse MAT, Java Flight Recorder (JFR), and JDK Mission Control (JMC).
        - Developed a completion-time estimator combining live metrics with regression on historical workloads.
        - Engineered duplicate detection for data ingestion pipelines processing millions of items.
        - Extended legacy Apache Lucene index schemas with custom fields, data backfilling, and search support.
      ] else if systems [
        - Diagnosed execution bottlenecks, excessive heap allocations, and memory inefficiencies in the JVM using Eclipse MAT, Java Flight Recorder, VisualVM, and JDK Mission Control.
        - Built completion-time estimation and duplicate detection for pipelines ingesting millions of items.
      ] else [
        - Optimized JVM performance and memory use with VisualVM, Eclipse MAT, and Java Flight Recorder.
        - Built completion-time estimation and duplicate detection for pipelines ingesting millions of items.
      ]
    ]

    #work-heading(
      [Research Assistant | #emph(link("https://gitlab.com/vsqoe", "GitLab Project Organization"))],
      [Networks and Systems Security Lab - IIITD | #link("https://iiitd.ac.in/IHERN/joinus.php", "Website")],
      "Delhi, India",
      datetime(year: 2024, month: 5, day: 1),
      datetime(year: 2025, month: 6, day: 1),
    )[
      - Researched ways to limit video quality loss when UDP blocking forces QUIC-TCP transitions.
      #if systems [
        - Modified Chromium's network stack to detect UDP connectivity changes, and extended OpenLiteSpeed to pass congestion control state to the Linux kernel through eBPF maps.
        - Wrote eBPF programs in C that trace TCP state through kernel tracepoints and adjust the congestion window at runtime, with Shell and Python tooling to collect and process the logs.
      ] else [
        - Modified Chromium and OpenLiteSpeed to signal transitions over HTTP headers, and wrote eBPF programs that reuse congestion control state to reduce TCP slow start and buffering.
      ]
    ]
  ]
]

#let awards-section(include-projects-brief: true) = [
  #custom-title("Awards")[
    - Awarded the *Summer Undergraduate Research Fellowship* (2023) by *IRD-IIITD*#if include-projects-brief [ for the project _"Utilizing Ultrasonic Distance Sensors as a Mapping Tool to Design User-Friendly CST"_].
    - Awarded the *CHANAKYA Fellowship* (2024) by *iHub Anubhuti Foundation*#if include-projects-brief [ for the project _"A Unified Approach to User Emotion Detection through Emojis and Textual Analysis"_].
  ]
]

#let open-source-section() = [
  #custom-title("Open Source Contribution")[
    Active open-source contributor to #strong(underline(link("https://github.com/microsoft", "Microsoft"))) (primarily MSSQL integrations including `mssql-rs` and `mssql-django`), #strong(underline(link("https://github.com/cloudflare", "Cloudflare"))), #strong(underline(link("https://github.com/llvm", "LLVM"))), #strong(underline(link("https://github.com/nushell", "Nushell"))), #strong(underline(link("https://github.com/github", "GitHub"))), and other projects, contributing issues, features, bug fixes, developer tooling, pull requests, code reviews, and documentation. A complete timeline of contributions is available at #strong(underline(link("https://osc.9th.fun", "osc.9th.fun"))).
  ]
]
