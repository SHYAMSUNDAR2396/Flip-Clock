# Design System Specification: Tactical Hardware

## 1. Overview & Creative North Star
**Creative North Star: The Analog Monolith**

This design system is built to transform a digital interface into a piece of high-end, tactile hardware. We are moving away from the "app" aesthetic and toward "instrumentation." The goal is **Tactile Minimalism**: a high-contrast, brutalist environment where every pixel serves a functional purpose. 

We break the "template" look by leaning into heavy, monolithic forms and aggressive negative space. By utilizing a landscape-only orientation, we treat the screen as a physical object—a heavy slab of machined glass and charcoal steel. There are no decorative flourishes; the beauty is derived from the precision of the typography and the mathematical rhythm of the layout.

---

## 2. Colors & Surface Philosophy
The palette is strictly monochromatic to enforce a sense of focus and industrial authority.

### The "No-Line" Rule
Traditional 1px borders are prohibited. In this system, boundaries are defined by **mass**, not lines. Separation between sections is achieved exclusively through shifts in tonal depth or purposeful gaps from the spacing scale.

### Surface Hierarchy & Nesting
We use a "Physical Stack" approach. The interface is treated as a machined housing with recessed or elevated components.
- **Base Layer:** `surface_container_lowest` (#0E0E0E) - The outer chassis.
- **The Stage:** `surface` (#131313) - The main background area.
- **The Module:** `surface_container` (#1F1F1F) - The flip cards and interactive modules.
- **The Indicator:** `primary` (#FFFFFF) - Reserved for high-priority actions and active states.

### Signature Texture: The Dot Matrix
To bridge the gap between digital and physical, apply a subtle, repeating dot-matrix pattern (opacity 5-8%) over the `surface_container` modules. This breaks the flatness of the charcoal and mimics the texture of industrial LED displays or textured plastic.

---

## 3. Typography
Typography is the "software" inside the "hardware." We use a high-contrast pairing to distinguish between data (the time) and metadata (the UI labels).

- **The Data (Digits):** `display-lg` (Plus Jakarta Sans / Nunito ExtraBold). These are massive, heavy, and rounded. They represent the physical flip tiles. Use `on_surface` (#E2E2E2) for active digits.
- **The Metadata (Labels):** `label-md` (Inter). Always uppercase with a `+0.1em` letter-spacing. These function like etched serial numbers on a machine. Use `on_surface_variant` (#C6C6C6) to keep them secondary to the time.

---

## 4. Elevation & Depth
We reject standard drop shadows. Depth in this system is "Ambient" and "Tonal."

- **The Layering Principle:** To "lift" a card, do not add a shadow. Instead, place a `surface_container_high` (#2A2A2A) card on a `surface` (#131313) background. The contrast in value provides all the necessary separation.
- **The Ghost Border:** If extreme definition is required (e.g., in high-glare environments), use a "Ghost Border": 1px `outline_variant` (#474747) at **15% opacity**. It should be felt, not seen.
- **Tactile Recess:** For the Navigation Rail, use `surface_container_lowest` (#0E0E0E). This creates a "recessed" look, suggesting the rail is carved into the device’s frame.

---

## 5. Components

### Flip Cards (The Core Module)
The centerpiece of the system. 
- **Structure:** Nearly square containers using `xl` (1.5rem) roundedness.
- **Color:** `surface_container` (#1F1F1F).
- **The Split:** A horizontal 2px gap using `surface_container_lowest` (#0E0E0E) to simulate the mechanical hinge.
- **Texture:** Overlay the Dot Matrix pattern only on the top half of the card to create a subtle lighting shift.

### Navigation Rail (The Control Strip)
- **Width:** Fixed at 56dp (referenced as `16` on the spacing scale).
- **Background:** `surface_container_lowest` (#0E0E0E).
- **Active State:** A 4px `primary` (#FFFFFF) dot positioned to the left of the icon. Icons use `secondary_fixed_dim` (#ADABAA) when inactive.

### Buttons
- **Primary:** Rounded rectangles (radius `full`) using `primary` (#FFFFFF) with `on_primary_container` (#000000) text. These should feel like physical "glow" buttons.
- **Ghost:** No background, `on_surface` text, uppercase `label-md` styling. Used for non-destructive settings.

### Inputs & Toggles
- **Inputs:** Recessed boxes using `surface_container_lowest`. No borders. Text is `body-md`.
- **Dividers:** **Forbidden.** Use a `20` (4.5rem) spacing gap to separate content blocks instead of a line.

---

## 6. Do’s and Don’ts

### Do
- **Embrace Asymmetry:** In landscape, offset the clock to the right and keep the labels to the far left. Use the negative space to create tension.
- **Use "Heavy" Spacing:** Use the `24` (5.5rem) spacing value for margins to make the UI feel expensive and intentional.
- **Stick to the Grid:** Every component must align to the 0.1rem/0.2rem incremental scale to maintain the "machined" feel.

### Don’t
- **No Gradients:** We use solid tonal shifts. Gradients feel "software-heavy"; we want "hardware-heavy."
- **No Motion Blur:** Transitions between digits should be "snappy" and mechanical. If animating the flip, ensure the easing is "back-in" or "elastic" to mimic a physical spring.
- **No Soft Grays:** Avoid mid-range grays. Stick to the deep charcoals (#1E1E1E) or the crisp light grays (#D0D0D0) to maintain high-impact legibility.