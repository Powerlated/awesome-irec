  * I think for the past two years, we've been trying to build a Starship before we even had a Falcon 9
  * Just like how SpaceX took over the launch world by using boring parts (gas-generator engine, Al-Li alloy), combined with a world-shaking landing algorithm and grid fins, I think that we need to do something similar to take over 30K SRAD.
  * Our Merlin 1D will be a Raspberry Pi Zero 2 W. It's a workhorse, crazy powerful 4c4t for $15. Our landing algorithm will instead be an airbrake algorithm. The Falcon 9 landing algorithm optimizes for v=0 at y=0, we will optimize for v=0 at y=30,000 ft since you get the most apogee points for targeting *exactly* 30,000 ft.
  * Then, ***IF*** the team succeeds with a Raspberry Pi setup for multiple years in a row (and it is perfectly okay if this never happens, nothing wrong with it. SpaceX is still the world's dominant launch provider by mass and launches even if Starship never works out), then the team can and should consider using a custom flight computer. CONSIDER, not GO WITH.
  * Likely, a Linux-based flight computer will likely be optimal regardless of how successful you are with the Pi, because to get *more* powerful than the Pi, you'll need to lay out your own DRAM, own SOC, and whatever the f*ck else you need.
  * Even if the Pi fails, the dual EasyMini backup will take care of recovery.

  Recruiting:
      1. At activity fairs, starting off with "Are you looking for an engineering project to dive deep into?"
      2. Meeting 0 presentation that establishes that this year, the team is building the Avionics equivalent of the Falcon 9, instead of attempting to build a Starship. It will lay out the right way to learn from SpaceX and the wrong way to learn from SpaceX. Also establishes time commitment and commitment to being at test launches.
      3. By Meeting 1, the majority of prospects (expected 50 in Meeting 0) will have not returned. This is by design, as the mentorship capacity of the Avionics team is only 2 or 3 freshmen, which sets a hard cap on how many people the team can effectively support.
      4. In January, the Avionics lead will handpick, reach out and offer trip spots to freshmen that are contingent on their total commitment (in a reasonable way) to the mission. This includes, availability at the Spring test launches, availability during the Tech Weeks before test launches, and of course, total availability for the trip.

  More Meeting 0 plans:
      * Directing people who would like fabrication work more to Structures
      * Making an Avionics-Payload collab official
        * Avionics makes PCBs for Payload
        * Avionics gives Payload our software expertise 
        * Payload gives us their rapid prototyping expertise
      * Constantly reemphasizing that the rocket costs more than my car
      * "The reason why I am taking this mission so seriously this year, is because, as I'm sure all of you who played sports, did theatre, marching band, robotics, whatever, all of you know that what makes something like this fun is taking the mission extremely seriously, so you can have fun knowing you're doing something amazing."
      * There will be props tables around the room, and one table will be labeled "Rapid Prototyping", and it will purposefully have an extremely messy bodge that we plan to fly this fall, with a Raspberry Pi (acting as the real flight computer) parasiting the sensors from last year's flight computer, using wires soldered to the I2C test points on the last gen flight computer. It will be used to emphasize the importance of rapid prototyping skill and the ability to hack something together.
      * Clarify that the 4 hours of weekly meetings will mostly be unstructured time that will be used for socializing, collaborative planning, design reviews, and studying together
  