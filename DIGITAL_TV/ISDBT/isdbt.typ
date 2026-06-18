// 1. PAGE SETUP & VERTICAL LINE TRICK
// 1. PAGE SETUP & VERTICAL LINE TRICK
#set page(
  paper: "a4",
  margin: (x: 2cm, y: 2.5cm),
  fill: rgb("#F4EBD8"), // Your old paper background color
  background: context {
    let current-page = counter(page).get().first()
    
    // Only draw the vertical line if we are on page 1
    if current-page == 1 {
      pad(
        top: 5.5cm, // Clears the title header
        bottom: 2.5cm, 
        align(center, block(width: 0.5pt, height: 100%, fill: luma(150)))
      )
    }
  }
)
// 2. TYPOGRAPHY SETUP (Added fallbacks to fix the Helvetica error)
#set text(font: ("Fira Code", "Arial" ), size: 10.5pt, fill: luma(30))
#set par(justify: true, leading: 0.65em)
#show heading: set text(fill: rgb("#0A66C2")) 

// 3. TITLE HEADER
#align(center)[
  #text(size: 22pt, weight: "bold")[The Future of Broadcasting]
  #v(0.5em)
  #text(size: 14pt, weight: "medium", fill: luma(100))[Bridging Networks with ISDB-T and IPDC]
  #v(2em)
]

// 4. COLUMN LAYOUT TRIGGER
#show: columns.with(2, gutter: 1.2cm)

= The Convergence Era
For decades, telecommunications and broadcasting existed in silos. Today, that barrier is dissolving. *ISDB-T* (Integrated Services Digital Broadcasting - Terrestrial) and *IPDC* (IP Data Cast) are at the forefront of merging standard broadcast reach with the flexibility of internet protocols.

= What is ISDB-T?
Developed in Japan and adopted across South America and parts of Asia, ISDB-T is a digital terrestrial television standard. Unlike standards that treat mobile and fixed receivers differently, ISDB-T was designed from the ground up to be robust for both. It segments its bandwidth, allowing high-definition TV to be broadcast simultaneously with lightweight signals (like 1seg) for mobile devices on the same channel.

= Enter IPDC (IP Data Cast)
While traditional broadcasting transmits MPEG-2 Transport Streams designed purely for audio and video, the modern world speaks IP (Internet Protocol). 

*IPDC* allows broadcasters to encapsulate standard IP packets inside the broadcast transport stream. Instead of just sending a video feed, the broadcast tower acts as a massive, one-to-many data pipe. 

= Why This Matters
Broadcasting IP over the airwaves solves several critical bottlenecks in modern network infrastructure:

*1. Infinite Scalability*
Cellular networks (4G/5G) suffer from congestion when thousands of users request the same data simultaneously in a dense area. IPDC over ISDB-T delivers data to one person or one million people using the exact same amount of bandwidth. 

*2. Connected Vehicles & IoT*
Modern vehicles require massive over-the-air (OTA) firmware updates. Delivering these via cellular networks is expensive and bandwidth-intensive. IPDC allows automakers to broadcast encrypted firmware updates to millions of cars simultaneously.

*3. Emergency Warning Systems*
When natural disasters strike, cellular networks often fail due to physical damage or traffic overload. ISDB-T is highly resilient. Through IPDC, rich emergency data?such as high-resolution evacuation maps and real-time shelter statuses?can be reliably pushed to mobile devices and digital signage, even when the internet goes down.

= The Road Ahead
By combining the one-to-many efficiency of ISDB-T with the universal language of IPDC, broadcasters are no longer just content providers; they are evolving into essential data delivery networks. 

As we look toward next-generation broadcasting, the integration of broadband and broadcast will become seamless, unlocking new business models for telcos, broadcasters, and hardware manufacturers alike.
