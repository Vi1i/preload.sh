---
title: "Hello World"
date: 2021-02-07T11:21:20-06:00
draft: true
---

## About Lawrence
A brief summary, I grew up in a relatively remote and rural area of the United States.
For example, I had dial-up until 2012 when I moved out to college.

I went to school for Computer Science, ran some clubs, and captained a collegiate blue/red team for a couple years.

During those years, I landed my first development job as a Web Developer at a small company for PHP with Laravel.
Eventually, I moved onto an Intern Software Developer at Blue Medora.
During my third year at the university, I applied for a  Systems Administrator at the university.
With the Systems Administrator position, the benefits paid for the rest of my undergraduate and then graduate degree.
After my partner and I finished our respective graduate degrees, they found work in the Chicago area, and I followed.
Today I work as a Linux Systems Engineer at a financial institution.

Outside of work, I spend much of my time reading. Besides reading, my hobbies include making terrain scenes, doing useless development, spending money on a home lab, and playing video games.

## The Reason Behind the Blog
A quick answer is: A mentor of mine recommended it to document and work on my skills after I left academia.
The long answer is a bit more convoluted.
Documentation is the main reason, but not the whole picture.
At some point, I would like to move back towards academia for a Ph.D., and a filled blog of my work that can show off my knowledge areas will be beneficial.
Recently, a friend reached out to me about blogging, which spurred my interest.
Having another person to keep me in line is a bonus.
Motivation can be challenging, and I certainly will appreciate the help.

The documentation will help with remembering what I have done when I come back to a project.
And, I don't mean what I currently have, but what it took to get me there.
I want to know four years from now why I made individual infrastructure choices and used a specific `gcc` flag or memory reference.

Keeping it public will force me to re-evaluate how I write up information and allow for the public shaming that comes with a blog with minimal posts or large gaps.
Plus, I may find people who need some of the information I find or can point out exactly how wrong I am.

Finally, I may be able to help some of my fellow people who find forum posts or StackOverflow questions empty except for some desperate lonely person.
Obviously, cite XKCD here.

{{< warning >}}
I am by no means the end-all on best practices about anything.
Part of the blog will hopefully become better well rounded at best.
{{< /warning >}}

## Topics
Overall, you can already guess the topic's sphere I will cover _Technology_ with emphasis on _development_ and _security_.

I would like to put forward now that I will do my best to cite sources and provide accurate information.
The anger that misinformation brings me is non-trivial, and I will do my best to not do this.

{{< warning >}}
If anyone finds a mistake, please email me so I can look into the issue.
{{< /warning >}}

This is my blog, and I can post whatever I want for the most part, but I do have _some_ idea of some areas I would like to grow in.

### I Would Like to Cover
I am not a person who really gets excited about the latest phone, monitor, or home device.
There is nothing wrong with these, and I have found myself weirdly outside this subject area with my peers.
When I say tech, I think more in line with new software libraries and tools, operating systems, security, and the theory behind much of these.
Much of my development and theory focus has been lower-level, and I will keep pushing that way.

So to be clear, I am likely to cover:
* Development projects that I develop or work on
  * Networking
  * HPC
  * Distributed
  * OS Development
  * Simulations
* Cybersecurity
  * Networking
  * Binary Analyses
  * Malware/Virus/etc
* Politics in Technology
  * Privacy
  * Digital Divide
  * Social Exclusion
  * Bots
* Code Review
  * Personal Projects from the Past
  * Current Projects
* My Home Infrastructure
  * What I have
  * Why I have it
  * How to replicate it
  * This will likely be the closest I will come to actual tech and reviews

### I am Unlikely To Cover
Saying what I may never cover is weird to me, but as I attempt to use this blog as a space to grow in, I can guess what I won't really do.
To be honest, I detest frontend development.
I think the UX design is impressive, but no interests from my side.
And my past work on web stacks has really dried up my wonder for web development.
I don't really keep up with current devices unless I am shopping for something.
So, not likely to talk about releases of tech.
I apologize ahead of time.

I will unlikely touch much of Windows, maybe for some tools here or there or because the information I am reading will use Windows as an example.
I am not a fan of WLS, and I mainly just use the terminal for my work.

## The Current Plan
The current plan that I would like to lay down here is a rough road map to get me going as to what will happen.
With all my hate on covering web stuff, my next post after this one will likely cover setting up the blog.
Which I find amusing, but _Hugo_ was easy to set up and use.

I have some current things I _want_ to pursue, so below is going to be a roadmap:

* ~~Introduce myself and cover what this blog is about in-depth.~~
* Post about setting up the blog
* An easy post on my setup, dotfiles, tools, etc
* Post(s) on creating a network tap for monitoring from USB driver -> network driver -> reading in the frames -> processing -> analyzing
* Staying anonymous on the web
* Network DPI, what can your ISP's and other actors see?
* Determining Community Manipulation/Propaganda
* Programmatically Determining Community Manipulation/Propaganda
* Posts(s) on my home infrastructure
* Getting familiar with the OS boot process, i.e., writing an MBR and GPT bootloader
* Gameboy emulator code review and revamp
* Binary Analyses with AST's
* DDoS amplification code review and revamp
* Terrain Generation code review and revamp
* Some ML review
* CMake and should I find something new
* My hate for Ruby, not justified
* FAQ - If I get emails/questions, I will post/answer them here as well.
* Rinse and repeat, if I made it this far, then I am probably on a regular rotation of new content.

I may work with other people from time-to-time, unsure, but I will give credit when it is due.

### What Language(s) and Tool(s) to Expect
Knowing what I like to use, I would expect C++, Python, C, ASM, and Bash for languages (I know, ignore that I placed bash with these) that you will see me use.
I may dip into Rust or Go, but I doubt it.
I did like Rust, but it is just missing a couple things that I really wanted, but making a bootable OS from it was fun.

I use Linux for all of my development or 99% of the story.
Apologies, I have familiarity with MacOS enough that if someone has questions, I can probably answer them.
With some of my development, I may be more inclined to create cross-platform work, but others less.
But MacOS is usually a more comfortable addition than Windows, as I am not a knowledgeable Windows developer.

I mainly use `vim` heavily modified, `kitty`, and `tmux`.
So apologies, answering questions about other tools may be more challenging for me.

### Project's
As noted in the long list for the roadmap, several projects to work with.
These, I will typically provide a full source for, as well as a walkthrough of everything.
There may be caveats to some of this. I am unsure if I want to host the full code to make a DDoS amplification attack.
I will make sure to post all relevant sources for people to see as well.
This will likely be using GitHub.

### Reviewing Past Code && Revamp
I recognize I am not a Software Developer and that my development strategies and workflow are likely wrong or misguided.
To tackle this knowledge gap, I plan to review older projects and then revamp them.
This will allow me to see where I developed from and cover a broader range of topics than I usually would.

Much of the code review will cover my graduate work, maybe some undergraduate work.
Some of the projects fall under disclosure agreements, and faculty may not wish to be published for students to find.
The first attempt at a review of a project will likely be with a good friend of mine so that they can rip me a new one and break down how to review.

### Schedule
I will attempt to set up a schedule and follow that.
The initial schedule will likely be a bi-monthly post on Sunday night.

If I am in a cadence, I will update the home page with a notice.

## Final Note
As of now (2021-02-01), I have no plans on adding ads or using this as a means to generate income.
This is not the purpose of the site, nor do I approve of tracking/selling people's information.
I personally don't see that changing soon.
