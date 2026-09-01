#import "utils.typ": *
#import "@preview/oxifmt:1.0.0": strfmt

#let data = yaml("metadata.yml")

// Put your personal information here, replacing mine
#let name          = data.at("name")
#let location      = data.at("location")
#let email         = data.at("email")
#let github        = strfmt("github.com/{}", data.at("githubUsername"))
#let linkedin      = strfmt("linkedin.com/in/{}", data.at("linkedinUsername"))
#let phone         = data.at("phone")
#let personal-site = data.at("website")

#show: resume.with(
  author: name,
  // All the lines below are optional.
  // For example, if you want to to hide your phone number:
  // feel free to comment those lines out and they will not show.
  location: location,
  email: email,
  github: github,
  linkedin: linkedin,
  phone: phone,
  personal-site: personal-site,
  // accent-color: "#26428b",
  font: "New Computer Modern",
  paper: "a4",
  author-position: left,
  personal-info-position: center,
)

/*
* Lines that start with == are formatted into section headings
* You can use the specific formatting functions if needed
* The following formatting functions are listed below
* #edu(dates: "", degree: "", gpa: "", institution: "", location: "")
* #work(company: "", dates: "", location: "", title: "")
* #project(dates: "", name: "", role: "", url: "")
* #extracurriculars(activity: "", dates: "")
* There are also the following generic functions that don't apply any formatting
* #generic-two-by-two(top-left: "", top-right: "", bottom-left: "", bottom-right: "")
* #generic-one-by-two(left: "", right: "")
*/

== Work Experience

#work(
  title: "Founder",
  location: "Bratislava, Slovakia",
  company: "DirectHeader",
  dates: dates-helper(start-date: "December 2025", end-date: "Present"),
)
#v(-0.5em)

- Founded and run an engineering company building AI software, SaaS platforms, and scalable web infrastructure for clients, owning delivery end-to-end from architecture through production
- Built DirectHeader Hub, the internal operating system powering client work across sales, analytics, billing, and support

#work(
  title: "Freelance Web Developer",
  location: "Bratislava, Slovakia",
  company: "Self-employed",
  dates: dates-helper(start-date: "2024", end-date: "2025"),
)

#v(-0.5em)

- Delivered custom web applications and marketing sites for small business and startup clients, handling scoping, design, development, and deployment end-to-end

== Skills

#grid(
  rows: 4,
  columns: (auto, 1fr),
  row-gutter: 0.75em,
  column-gutter: 0.5em,
  [*Languages:*], [TypeScript, JavaScript, Python, SQL],
  [*Frameworks:*], [React, Next.js, Node.js, Express, React Native (Expo), Tailwind CSS],
  [*Infrastructure:*], [PostgreSQL, Supabase, Docker, Cloudflare, Vercel],
  [*Tools:*], [Git, GitHub Actions, Vite],
)

#v(-0.5em)

== Projects

#project(
  role: "DirectHeader Labs",
  name: "Iveno.io",
  dates: dates-helper(start-date: "2026", end-date: "Present"),
  url: (
    "Live Project": "www.iveno.io",
  ),
  tech: ("TypeScript", "React", "Express", "PostgreSQL", "Docker"),
  desc: "Solo-built a reservation and booking platform for small businesses: customer booking flow, admin dashboard, and a background worker system."
)

#v(-3pt)

#project(
  name: "LuVerte",
  dates: dates-helper(start-date: "2026", end-date: "Present"),
  url: (
    "Live Project": "luverte.app",
  ),
  tech: ("Expo", "React Native", "Supabase", "OpenAI"),
  desc: "Building an AI-powered personal styling platform that recommends outfits using Expo, Supabase, and OpenAI."
)
