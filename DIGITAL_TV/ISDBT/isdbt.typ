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

== The Telecommunications Paradigm: Broadcasting vs. Unicasting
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
  === Shannon Hartley theorem
  #v(2pt)
  The Shannon Hartley formula to find the channel capacity is given by:
  #v(2pt)
  $ C = B times log_2 (1 + "SNR") $
  #v(2pt)
  Where:
- C is the channel capacity in bps
- B is the available bandwidth of the channel in hertz (Hz)
- SNR is the signal-to-noise ratio, expressed as a linear value ("SNR" = signal power / noise power).
  #v(2pt)
which defines the maximum rate at which information can be transmitted over a communications channel of a specified bandwidth in the presence of noise.
#v(2pt)
  Understanding this triad is best achieved through a clear, everyday acoustic analogy: an orator attempting to communicate a complex message to a specific listener across a massive, crowded, and echoing banquet hall.
  #v(2pt)
#text(weight: "bold")[The Transmitter: The Origin of Intent]   
 #v(2pt)
  The transmitter serves as the source of intent. It is responsible for formatting the raw information, encoding it for survival, modulating it onto a carrier wave, and amplifying the signal to ensure it has the kinetic energy required to cross the void.
  In radio frequency (RF) engineering, the transmitter takes raw binary data (the thought) and maps it into electrical symbols. It then utilizes an oscillator to generate a high-frequency radio carrier wave. A modulator alters the amplitude, frequency, or phase of this carrier wave to represent the binary symbols. Finally, a high-power solid-state RF amplifier takes this microscopic, modulated voltage and boosts it to thousands of watts, pushing the electromagnetic wave out of the transmission antenna and into the atmosphere.  
  #v(2pt)
#text(weight: "bold")[The Channel: The Turbulent Medium]
  #v(2pt)
  The channel is the physical space residing between the transmitter and the receiver. It is an inherently hostile, chaotic environment that actively degrades the integrity of the transmitted signal through physics-driven mechanisms: attenuation, multipath interference, and thermal noise.
  In telecommunications, the channel represents the atmospheric and topographic reality of the Earth. Electromagnetic waves decay exponentially over distance, strictly following the inverse-square law. The signal reflects off skyscrapers, mountains, airplanes, and atmospheric inversion layers, causing multiple delayed versions of the signal to arrive at the receiver. Background cosmic microwave radiation, solar flares, and overlapping signals from adjacent cellular networks inject a persistent noise floor that the signal must overcome to be detected.
    #v(2pt)
#text(weight:"bold")[The Receiver: The Interpreter]
  #v(2pt)
  The receiver acts as the final destination and interpreter. It is tasked with capturing the degraded, echo-filled signal from the environment, isolating it from the overwhelming background noise, reversing the modulation, and decoding the data back into the original message.
  In a modern broadcast system, the receiver’s antenna captures microscopic, millivolt-level fluctuations from the air. A tuner isolates the specific target frequency block, rejecting all out-of-band energy. An analog-to-digital converter digitizes the incoming analog wave, and digital signal processors utilize complex mathematical algorithms to equalize the multipath damage, correct binary errors, and present a flawless video or audio stream to the end user.
]
