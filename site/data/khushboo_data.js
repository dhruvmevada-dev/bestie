export const KHUSHBOO_DATA = {
  profile: {
    name: "Khushboo Mistry",
    firstName: "Khushboo",
    monogram: "K.",
    title: "Researcher, Creative Thinker & Midnight Philosopher",
    college: "VGEC",
    location: "Gujarat, India",
    tagline: "Crafting thoughtful work by day, chasing 1 AM conversations & warm chai by night.",
    bio: [
      "Welcome to my little corner of the internet — part creative portfolio, part personal scrapbook. I'm Khushboo: an engineering student at VGEC who loves turning messy ideas into structured research, honest conversations, and memorable stories.",
      "When I'm not diving into research papers or refining presentations, you'll find me with a warm mug of coffee, headphones on, journaling late-night thoughts, or laughing over Tameta nu shak rotli."
    ],
    currently: [
      { icon: "☕", label: "Sipping", value: "Warm Chai & Coffee" },
      { icon: "📚", label: "Exploring", value: "Research & Systems" },
      { icon: "🎧", label: "Listening", value: "Midnight Lo-Fi" },
      { icon: "🌙", label: "Active Hours", value: "Peak at 1:00 AM" }
    ],
    traits: [
      { emoji: "🧠", title: "Solution Finder", desc: "Breaks down tough academic & life puzzles with calm clarity." },
      { emoji: "💯", title: "Brutally Honest", desc: "Zero fake formalities — real, grounded, and always genuine." },
      { emoji: "🌙", title: "Night Owl", desc: "Best ideas and deepest conversations happen after midnight." },
      { emoji: "📸", title: "Memory Keeper", desc: "Notices the little details everyone else forgets." }
    ]
  },

  portfolio: {
    filters: ["All", "Research", "Projects", "Writing"],
    items: [
      {
        id: "research-synthesis",
        category: "Research",
        badge: "Academic Research",
        year: "2026",
        title: "21-Paper Literature Synthesis & Presentation",
        summary: "Comprehensive literature review, comparative analysis, and structured academic presentation prepared at VGEC.",
        details: "Synthesized 21 peer-reviewed research papers into a cohesive problem statement, methodology comparison matrix, and defense-ready slide deck. Focused on clarity, citation rigor, and answering tough faculty Q&A with confidence.",
        tags: ["Literature Review", "Research Design", "Technical Deck"],
        accent: "#C5A3FF",
        doodle: "assets/pics/03_doodles_accents/12_open_journal_pen.webp"
      },
      {
        id: "systems-problem-solving",
        category: "Projects",
        badge: "Engineering & UI",
        year: "2026",
        title: "Personal Digital Space & Interactive Scrapbook",
        summary: "A bespoke web experience blending editorial portfolio presentation with interactive 3D keepsakes.",
        details: "Designed around warm pastel aesthetics, tactile paper textures, custom illustrated poses, and 60fps 3D CSS perspective interactions — proving that technical work can feel deeply human.",
        tags: ["Web Experience", "3D CSS", "Creative Direction"],
        accent: "#F4A7B9",
        doodle: "assets/pics/03_doodles_accents/11_sparkles.webp"
      },
      {
        id: "academic-comms",
        category: "Writing",
        badge: "Communication",
        year: "2026",
        title: "Precision Academic & Faculty Communication",
        summary: "Crafting clear, respectful, and persuasive academic proposals, abstracts, and review responses.",
        details: "Iterative drafting and tone calibration for research submissions, faculty correspondence, and project documentation — turning stressful deadlines into polished, confident communication.",
        tags: ["Technical Writing", "Editing", "Clarity"],
        accent: "#9EC5AB",
        doodle: "assets/pics/03_doodles_accents/09_bookmark.webp"
      },
      {
        id: "midnight-journal",
        category: "Writing",
        badge: "Creative Prose",
        year: "2025–2026",
        title: "1 AM Reflections & Bilingual Shayari",
        summary: "A curated collection of late-night thoughts, humorous observations, and heartfelt verses.",
        details: "Blending Hindi, Gujarati, and English expressions into bite-sized reflections that capture everyday warmth, friendship, and the quiet magic of late-night conversations.",
        tags: ["Storytelling", "Poetry", "Journaling"],
        accent: "#F6C28B",
        doodle: "assets/pics/03_doodles_accents/04_crescent_moon.webp"
      }
    ],
    skills: [
      { name: "Research & Literature Synthesis", level: 96 },
      { name: "Presentation & Storytelling", level: 94 },
      { name: "Analytical Problem Solving", level: 92 },
      { name: "Editorial & Creative Writing", level: 90 },
      { name: "Empathy & Team Leadership", level: 99 }
    ]
  },

  journal: {
    shayaris: [
      {
        id: 1,
        type: "funny",
        text: "Dost woh nahi jo har waqt saath ho,\nDost woh hai jo har waqt yaad aaye —\nJab pizza khaate waqt guilt aaye 🍕",
        author: "Dhruv ke dil se"
      },
      {
        id: 2,
        type: "sweet",
        text: "Teri har 'Good Night 🌉' pe\nMeri neend chain se aati hai,\nTu ho toh raat bhi\nSubah jaisi lagti hai. 🌙",
        author: "Dil se"
      },
      {
        id: 3,
        type: "funny",
        text: "Research papers download kiye 21,\nSirf isliye ki tu akeli na ho —\nYaar! Yahi toh hai dosti,\nKoi baat karo toh khud bhi woh ho. 📚",
        author: "A true story"
      },
      {
        id: 4,
        type: "sweet",
        text: "Tu kehti hai 'Sui ja',\nMain kehta hun 'Na',\nYeh chhoti si zidd mein\nChhupi hai dosto ki duniya. 💫",
        author: "1 AM, June 2026"
      },
      {
        id: 5,
        type: "funny",
        text: "Tameta nu shak rotli khaai,\nAur tune bataya itne pyaar se,\nYaar! Is dosti mein hai\nHar cheez mast apne andaaz se. 🍅",
        author: "Dinner Chronicles"
      },
      {
        id: 6,
        type: "deep",
        text: "Jab mood nahi hota bolne ka,\nTab bhi tu samjh jaati hai —\nBina bole, bina pooche,\nBas saath rehke chain le jaati hai. 🌿",
        author: "Samjhe samjhaaye bina"
      },
      {
        id: 7,
        type: "sweet",
        text: "Tujhe formalities se nafrat hai,\nMujhe yahi pasand hai teri,\n'Eeww, stop it' wali dosti mein\nHai sacchi mohabbat teri. 💞",
        author: "Anti-formality club"
      },
      {
        id: 8,
        type: "funny",
        text: "Single single messages bhejta hun,\nTu mana karti hai baar baar,\nPar yaad rakh Khushboo,\nMeri aadat mein hai mera pyaar. 💌",
        author: "Notification overload"
      }
    ],
    quotes: [
      { quote: "A good friend knows all your stories. A best friend helped you write them.", context: "Like our research paper saga 😂" },
      { quote: "Friendship is being equally weird together.", context: "1 AM conversations, no questions asked" },
      { quote: "In the cookie of life, friends are the chocolate chips.", context: "You're the extra chips in my cookie, Khushboo 🍪" }
    ]
  },

  playlist: [
    {
      id: "midnight-1am",
      title: "1 AM Conversations",
      artist: "Midnight Lo-Fi • Warm Rhodes",
      duration: "03:24",
      mood: "Cozy & Reflective",
      notes: [261.63, 329.63, 392.00, 493.88],
      color: "#C5A3FF"
    },
    {
      id: "chai-rain",
      title: "Chai & Campus Rain",
      artist: "VGEC Afternoon • Acoustic",
      duration: "02:58",
      mood: "Calm Focus",
      notes: [293.66, 349.23, 440.00, 523.25],
      color: "#9EC5AB"
    },
    {
      id: "paper-sprint",
      title: "21 Papers Study Sprint",
      artist: "Deep Work • Soft Synth",
      duration: "04:12",
      mood: "Productive",
      notes: [220.00, 261.63, 329.63, 392.00],
      color: "#F6C28B"
    },
    {
      id: "golden-hour",
      title: "Good Night 🌉",
      artist: "Starlight • Ambient Chime",
      duration: "03:45",
      mood: "Dreamy",
      notes: [246.94, 311.13, 369.99, 493.88],
      color: "#F4A7B9"
    }
  ],

  memories: [
    {
      id: 1,
      title: "The 21 Papers Download",
      date: "February 2026",
      vibe: "Wholesome",
      emoji: "📄",
      caption: "21 papers, zero hesitation.",
      story: "Without a second thought, Dhruv downloaded 21 research papers just because Khushboo had a presentation with Purvi ma'am. 'You are going so I thought I do as well' — pure solidarity.",
      pose: "assets/pics/01_poses/03_laptop_tea_desk.webp"
    },
    {
      id: 2,
      title: "Perfecting the Ma'am Reply",
      date: "February 2026",
      vibe: "Funny",
      emoji: "✍️",
      caption: "'Is it ok??' — comedy gold.",
      story: "Spent a solid chunk of the afternoon crafting, editing, and re-crafting the perfect message to Purvi ma'am together. Pure teamwork and comedy gold.",
      pose: "assets/pics/01_poses/04_journaling_notebook.webp"
    },
    {
      id: 3,
      title: "More Entertaining Than Movies",
      date: "March 2026",
      vibe: "Iconic",
      emoji: "🎬",
      caption: "Plot twist: the chat was better.",
      story: "Khushboo was watching a movie and fell asleep. Dhruv showed up and casually said 'If I'm not mistaken, I'm more entertaining than those movies, isn't it?' Reader: it was true.",
      pose: "assets/pics/01_poses/01_coffee_mug_sweater.webp"
    },
    {
      id: 4,
      title: "The Pizza Guilt Trip",
      date: "March 2026",
      vibe: "Heartwarming",
      emoji: "🍕",
      caption: "'Aapde pachhi celebrate karishu.'",
      story: "Dhruv was at a friend's birthday enjoying pizza and felt guilty Khushboo wasn't there. Khushboo's instant reply: 'Aapde pachhi celebrate karishu.'",
      pose: "assets/pics/01_poses/07_hand_heart_lavender.webp"
    },
    {
      id: 5,
      title: "Jode J Suishu",
      date: "June 2026",
      vibe: "Sweet",
      emoji: "🌙",
      caption: "1 AM stubbornness = care.",
      story: "At 1 AM, Khushboo told Dhruv to sleep. Dhruv refused: 'Jode j suishu'. Logic failed, facts failed — sometimes stubbornness is just friendship.",
      pose: "assets/pics/01_poses/05_headphones_music.webp"
    },
    {
      id: 6,
      title: "Tameta Nu Shak Rotli",
      date: "March 2026",
      vibe: "Relatable",
      emoji: "🍅",
      caption: "Comfort food energy.",
      story: "When asked what she ate for dinner, Khushboo replied 'Tameta nu shak rotli'. Dhruv's response: 'Wow'. Iconic simplicity.",
      pose: "assets/pics/01_poses/06_vintage_camera.webp"
    }
  ],

  keepsakes: {
    reportCard: {
      title: "Friendship Report Card",
      subtitle: "Academic Year 2025–2026 • VGEC",
      overall: "A+",
      remark: "Khushboo is that rare friend who makes ordinary days extraordinary. Her sincerity, warmth, and brutally honest affection make her irreplaceable.",
      grades: [
        { subject: "Being There at 1 AM", grade: "A+", marks: "100/100" },
        { subject: "Sending Single-Single Messages", grade: "S+", marks: "∞/100" },
        { subject: "Helping with Excuses for Ma'am", grade: "A+", marks: "98/100" },
        { subject: "Research Paper Downloading", grade: "A", marks: "21/21" },
        { subject: "Feeling Guilty About Pizza", grade: "A+", marks: "100/100" },
        { subject: "Detecting Mood Changes", grade: "A+", marks: "99/100" }
      ]
    },
    certificate: {
      title: "Certificate of Extraordinary Friendship",
      recipient: "Khushboo Mistry",
      awardedBy: "Dhruv Mevada",
      institution: "VGEC University of Best Friendship",
      date: "Best Friend Day, 2026",
      body: "Proudly awarded to Khushboo Mistry for outstanding services to friendship, exceptional talent in saying 'Good Night 🌉' at exactly the right moment, courage under academic pressure, and making every conversation worth remembering."
    },
    reasons: [
      { emoji: "🫂", title: "You never judge me", detail: "I can say the most random, weird, dramatic things and you just… get it." },
      { emoji: "🧠", title: "You always have a solution", detail: "Whether it's dealing with Purvi ma'am or life problems — you find a way." },
      { emoji: "💯", title: "You're honest with me", detail: "You tell me the truth even when it's not what I want to hear." },
      { emoji: "🛡️", title: "You show up, always", detail: "Downloaded 21 papers just to support. That's everything." },
      { emoji: "✨", title: "You make boring things fun", detail: "Even research paper discussions and exam stress become bearable." },
      { emoji: "❤️", title: "You care about my health", detail: "Always asking 'Sui ja', worrying if I'm tired, making sure I eat properly." }
    ]
  },

  stickers: [
    { id: "sleepy", label: "Sleepy Coffee", img: "assets/pics/02_emojis_avatars/01_sleepy_coffee.webp", toast: "☕ Mood: Cozy coffee & slow mornings" },
    { id: "surprised", label: "OMG!", img: "assets/pics/02_emojis_avatars/02_surprised.webp", toast: "😲 Wait WHAT?! Tell me everything!" },
    { id: "shy", label: "Shy Blush", img: "assets/pics/02_emojis_avatars/03_shy_blush.webp", toast: "🥹 Aww stop, no formalities!" },
    { id: "cool", label: "Cool Vibes", img: "assets/pics/02_emojis_avatars/04_sunglasses_thumbs_up.webp", toast: "😎 Certified VGEC icon energy" },
    { id: "laugh", label: "Laughing Tears", img: "assets/pics/02_emojis_avatars/05_laughing_tears.webp", toast: "😂 1 AM jokes hitting different" },
    { id: "peace", label: "Peace & Love", img: "assets/pics/02_emojis_avatars/06_winking_peace.webp", toast: "✌️ Good vibes only!" }
  ]
};
