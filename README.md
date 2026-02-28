# Particle Console Commands <!-- omit from toc -->

Control the simulation of Orange Box particle effects (.pcfs)

## Table of Contents <!-- omit from toc -->

- [Description](#description)
  - [Rational](#rational)
  - [Remarks](#remarks)
- [Pull Requests](#pull-requests)

## Description

![preview](/media/preview.png)

This adds `particle_pause` and `particle_simulate` concommands to control particle simulations

### Rational

`r_particle_timescale` is a console variable which controls the timescale of particle systems. It is hidden in GMod (but available in `dev` branch). Since it is hidden, particle system simulations are not controllable by the user by default. `host_timescale` can indirectly scale particle simulations; otherwise, it scales the time of everything. 

Such control is necessary to ensure particles play back correctly with Stop Motion Helper. Currently, particle simulations are tick-bound and inconsistent with animation framerate. Hence, one must use `host_timescale`. However, this method can result in duplicate or skipped frames, which can be inconvenient for post-processing workflows (rendering Soft Lamp frames or calculating motion vectors for motion blur)

This addon provides alternative methods to indirectly scale particle simulation timing.

### Remarks

Prefer using `r_particle_timescale` to control timescales over this addon. 

This is best used with addons that use concommands, such as [Console Command Macro](https://steamcommunity.com/sharedfiles/filedetails/?id=3532714734).

## Pull Requests

When making a pull request, make sure to confine to the style seen throughout. Try to add types for new functions or data structures. I used the default [StyLua](https://github.com/JohnnyMorganz/StyLua) formatting style.
