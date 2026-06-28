#set text(font: "Fira Code")
//Center all heading
#align(center)[
  //Main title: 24pt and bold
  #text(size: 18pt, weight :"bold")[The evolution of broadcasting systems]
  //A tiny bit of vertical space between the lines
  #v(3pt)
  #text(size: 10pt,weight :"bold")[From Analogue to Digital Front-ends]
]
// vertical space of 15pt
#v(15pt)

#show:columns.with(2)
== Introduction
#v(2pt)
#[
  #set par(justify: true)
  The architecture of global telecommunications is defined by a relentless drive to optimize the utilization of the electromagnetic spectrum. As modern communication networks evolve to meet the staggering data demands of ultra-high-definition multimedia, smart city infrastructure, and pervasive mobile connectivity, the underlying transmission paradigms have undergone profound technological transformations.
  The broadcasting industry is not merely upgrading its equipment; it is fundamentally altering its mathematical approach to signal propagation. By transitioning from continuous physical waveforms to software-defined mathematical constructs, broadcast engineering has unlocked unprecedented levels of spectral efficiency, transmission robustness, and network convergence.
]

=== The Telecommunications Paradigm: Broadcasting vs. Unicasting
#v(3pt)
#[
  #set par(justify:true, linebreaks: "optimized")
  #set text(hyphenate: false)
  The two paradigms represent entirely divergent philosophies regarding network topology, statefulness, and the mathematical scaling of bandwidth utilization.
  #v(2pt)
  #text(weight: "bold")[Unicasting:] Point-to-point communication model.It serves as the foundation for the modern internet, governing everything from email delivery to standard video streaming.
  In a unicast architecture, a dedicated, unique data stream is established between a single transmitter (such as a remote content delivery network server) and a single receiver (such as a smartphone, tablet, or smart television). This relationship is highly stateful and bidirectional.
  The client and server engage in a continuous handshake protocol—typically utilizing the Transmission Control Protocol over Internet Protocol #text(weight:"bold")[(TCP/IP)]. Throughout the session, the receiver constantly acknowledges the successful receipt of data packets, negotiates dynamic bitrates based on local network congestion, and explicitly requests the retransmission of any lost or corrupted data.
  While unicasting allows for highly personalized, on-demand content delivery, its fatal flaw is a severe lack of physical scalability. The network resources required to sustain the architecture scale linearly—and often exponentially—with the number of concurrent users. If one million users request a live video stream simultaneously, the server must duplicate the exact same data stream one million times. This requires a massive escalation in backbone fiber-optic bandwidth, core routing infrastructure, and server compute power. When network demand exceeds the physical capacity of the routers or the cell towers, the unicast model degrades rapidly, resulting in latency spikes, packet loss, and severe buffering.
  #v(2pt)
  #text(weight: "bold")[Broadcasting:] Operates as a point-to-multipoint. Entirely stateless communication model. It bypasses the routing bottlenecks of the internet by relying on the inherent physics of electromagnetic wave propagation to deliver a single, universal payload to a theoretically infinite number of receivers within the coverage contour.
  A terrestrial broadcast transmitter radiating 100 kilowatts of effective radiated power #text(weight: "light")[(ERP)] from a mountaintop tower emits a continuous electromagnetic wave that propagates outward in all directions. The broadcast transmitter possesses zero knowledge of the receivers within its coverage area. There is no IP handshake, no return channel, no buffering, and no acknowledgment of receipt. The fundamental advantage of broadcasting is its absolute mathematical scalability. The spectral cost, processing power, and transmission energy required to serve a single receiver are mathematically identical to the cost required to serve ten million receivers. In the context of mass live events, national emergency alerting, and widespread linear media distribution, broadcasting remains the most spectrally efficient and infrastructure-light delivery mechanism in the telecommunications sector.

  #v(2pt)
  #text(size :10pt ,weight:"bold")[The Triad of Wireless Communication Systems]
  #v(2pt)
  Every wireless communication system, from primitive early-20th-century spark-gap radios to advanced 5G networks and ISDB-T television standards, fundamentally relies on an interdependent architectural triad: the transmitter, the channel, and the receiver.The interplay between these three components dictates the absolute limits of data throughput, heavily governed by the Shannon-Hartley theorem, 
  #v(2pt)
  = Shannon Hartley theorem
  #v(2pt)
  The Shannon Hartley formula to find the channel capacity is given by:
  #v(2pt)
  $ C = B times log_2 (1 + "SNR") $
  #v(2pt)
  Where:
- C is the channel capacity in bps
- B is the available bandwidth of the channel in hertz (Hz)
- SNR is the signal-to-noise ratio, expressed as a linear value ("SNR" = signal power / noise power)
]
