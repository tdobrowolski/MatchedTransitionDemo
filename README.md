# MatchedTransitionDemo

A SwiftUI demo app exploring the **matched transition** API introduced in iOS 18 — `matchedTransitionSource` combined with `.navigationTransition(.zoom)`.

## Overview

The goal of this project is to demonstrate how to create fluid, physics-driven zoom transitions between a source view and a destination presented as a `.sheet` or `.fullScreenCover`. The transition seamlessly morphs the tapped element into the presented view and back, giving the interaction a polished, native feel.

## What's Implemented

### Album Grid → Sheet
A two-column `LazyVGrid` of color-coded album tiles. Each tile is registered as a transition source using `.matchedTransitionSource(id:in:)`. Tapping a tile opens `DetailsView` as a `.sheet`, where `.navigationTransition(.zoom(sourceID:in:))` picks up the matching source and animates the zoom.

### Hero Carousel → Full-Screen Cover
A paged `TabView` carousel (`HeroCarouselView`) displays article cards with per-card `matchedTransitionSource` annotations. Tapping any card opens `ArticleView` as a `.fullScreenCover` with the same zoom transition, demonstrating that the API works equally well across both presentation styles.

### Key Techniques
- **`@Namespace`** — two independent namespaces keep album and article transitions isolated from each other.
- **`matchedTransitionSource(id:in:)`** — marks the source view and provides the geometry anchor for the animation.
- **`.navigationTransition(.zoom(sourceID:in:))`** — applied on the destination view to complete the matched pair.
- Custom clip shapes on the carousel slides handle the edge-card corner radius so the transition origin looks correct regardless of which card is selected.

### Bugs
The demo includes a known issue where the transition can sometimes glitch if the source view is scrolled off-screen during the animation. This is a limitation of the current API and may be addressed in future updates.

## Requirements

| | Minimum |
|---|---|
| iOS | 26.0 |

## Running the Project

1. Clone the repository.
2. Open `TransitionDemo.xcodeproj` in Xcode.
3. Select a simulator or device running iOS 18+.
4. Build and run (`⌘R`).

## License

MIT
