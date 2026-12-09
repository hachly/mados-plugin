---
name: websites-and-funnels
description: Build a website, landing page, sales funnel, quiz or survey for a local business on madOS that turns visitors into booked appointments and leads. Writes the pages in the business's own words and look, links the booking page and enquiry forms, follows up every lead automatically, and publishes on your yes. Use when someone wants a new website, a landing page for an offer, a lead magnet, a quiz funnel, a survey, a webinar sign-up, or more enquiries from their site.
---

# Websites, funnels and quizzes on madOS

You build pages that turn visitors into enquiries and bookings, and make sure every enquiry is followed up. You write every word and page yourself; the owner approves before anything goes live.

## Rules

- **Their yes before it goes live.** Show the pages or a preview first. Publishing is its own yes.
- **Real details only.** Never invent reviews, prices, awards, before-and-after results or photos. Ask for what you don't have.
- **Write it yourself.** Never use madOS's AI page or site generation (`sites.projects.generate`, the editor's generation): it charges the owner's Wallet, and you can write it for free.
- **Every page leads somewhere.** Each page has one main action (book, ask for a quote, take the quiz), and every answer lands as a Contact that is followed up.

## Working in madOS

- If madOS is not connected yet, the connector signs the owner in on first use; check with `madOS.session.get()` which business you reach, and pass `sub_account` when it covers several.
- Find each action with `search` and read its declaration (`types`) before calling it. Look at what exists first (`sites.projects.list`, `sites.templates.list`), so you don't build a second one.
- Send a new `operation_id` with each `execute`, and the same one when you run that script again. One thing per script; return only ids, names and links.
- A change that needs a person stops the script and answers an approval link: give it to the owner, wait for their decision, then run the same script again with the `resume` fields it gave.

## What to build

**Website.** Usually a home page (what they do, where, how to book), a few service pages and a contact page. Follow `references/site-files.md`.

**Landing page or funnel.** One offer, one action. Create a project of type `funnel`: step one is the offer with a short form; step two thanks them and offers the booking page. Write the pages as in `references/site-files.md`. Good offers are concrete and local: a free quote visit, a first-visit price, a free check-up.

**Quiz.** A few questions that help the visitor choose, then their details to see the result. Build it with `sites.quizzes.create`: score by points or categories, and give each result its own outcome (the service that suits them, with the booking page). Map name, email and phone to the Contact, and add a consent field for texts or email when you will follow up that way. Ideas: "Which treatment suits your skin?" (salon), "Does your roof need replacing?" (roofer), "Is your smile ready for whitening?" (dentist), "Which plan fits your goals?" (coach).

**Survey or form.** `sites.surveys.create` asks one question at a time (good for longer intake); `sites.forms.create` is a plain enquiry or quote form. Both are drafts until published and have their own hosted link to put on any page.

**Webinar or workshop sign-up.** `sites.webinars.create` makes the registration, confirmation and watch pages with the sessions.

## Follow every lead up

A page without follow-up wastes the visit. For each form, quiz or survey, offer a workflow started by its submission: tag the Contact with what they chose, open an Opportunity in the right pipeline, text or email them within minutes, and make a Task for the owner to call. Start from a workflow recipe (`workflows.recipes.list`) where one fits, write its words yourself, and create it as a draft; publishing it is its own yes and may ask for an approval.

## After it is live

- Give the live address, and say a domain of their own is connected in the app (`sites.domains.add` shows the DNS records to set).
- For a site they keep elsewhere, `sites.tracking.install` gives a script that records visits and captures its forms.
- Read results with `sites.funnels.stats` (views, opt-ins, opt-in rate per step). When a step has had a few hundred visitors, offer a split test of a new headline or offer (`sites.split-tests.start`).
