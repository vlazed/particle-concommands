# 3D Particle System Player <!-- omit from toc -->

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

Particle system simulations are not controllable by the user by default. There does not exist a method to scale only the time of the particle simulation--`host_timescale` could be used, but this scales the time of everything. Such control is necessary to ensure particles play back correctly with Stop Motion Helper. Currently, particle simulations are tick bound and inconsistent with animation framerate. Hence, one must use `host_timescale`. However, this method can result in duplicate frames, which can be inconvenient for Soft Lamp renders or motion blur post processing

This addon tries to provide methods to indirectly scale particle simulation timing. Unless a particle timescale exists, this is an alternative to make particle playback consistent to animation framerate. 

### Remarks

This is best used with addons that use concommands, such as [Console Command Macro](https://steamcommunity.com/sharedfiles/filedetails/?id=3532714734).

## Pull Requests

When making a pull request, make sure to confine to the style seen throughout. Try to add types for new functions or data structures. I used the default [StyLua](https://github.com/JohnnyMorganz/StyLua) formatting style.
