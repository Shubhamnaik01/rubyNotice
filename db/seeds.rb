# This clears old data so you don't get duplicates
Notice.destroy_all

puts "Seeding notices..."

Notice.create!([
  { 
    title: "Welcome to the Board", 
    body: "This is a pinned notice for everyone to see. It stays at the top of the feed to ensure important info is seen first!", 
    author_name: "System Admin", 
    category: "General", 
    pinned: true 
  },
  { 
    title: "MERN Stack Intern Needed", 
    body: "We are looking for a junior developer comfortable with React and Node.js for a 3-month internship in Bengaluru.", 
    author_name: "TechStart India", 
    category: "Job", 
    pinned: false 
  },
  { 
    title: "Weekend Hiking Trip", 
    body: "Join us this Sunday at 6:00 AM for a trek to Nandi Hills. Bring water and good shoes!", 
    author_name: "Adventure Club", 
    category: "Event", 
    pinned: false 
  },
  { 
    title: "Lost Keys in Lobby", 
    body: "Found a set of silver keys near the entrance this morning. Please contact the security desk to claim.", 
    author_name: "Office Security", 
    category: "Other", 
    pinned: false 
  },
  { 
    title: "Rails 7 Workshop", 
    body: "Learn the basics of Ruby on Rails and Hotwire in this 2-hour session. Registration is free for students.", 
    author_name: "Code Academy", 
    category: "Event", 
    pinned: false 
  },
  { 
    title: "Remote Freelance Writer", 
    body: "Searching for a content writer to help with technical documentation and blog posts. 10 hours per week.", 
    author_name: "Growth Agency", 
    category: "Job", 
    pinned: false 
  }
])

puts "Successfully seeded #{Notice.count} notices!"