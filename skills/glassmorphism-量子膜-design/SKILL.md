---
name: glassmorphism-design
description: Guide for creating Glassmorphism-style designs and code, specialized for the 'Quantum Film' (量子膜) brand. Use when the user asks for design tasks, UI components, or image generation related to Quantum Film or Glassmorphism style.
---

# Glassmorphism Design Skill (Quantum Film Edition)

This skill provides design guidelines, code snippets, and prompt strategies for creating "Quantum Film" brand assets in the Glassmorphism style.

## 1. Visual Philosophy: "Invisible Protection"

The core metaphor for "Quantum Film" is the **invisible shield**. The design should feel like a high-tech, transparent layer that enhances rather than obscures.

### Key Characteristics
- **Translucency (The "Membrane")**: The most important feature. Elements should look like frosted glass with blue gradient fills.
- **Floating Depth**: Elements float above clean backgrounds, casting soft blue shadows.
- **Clean Backgrounds**: Light/white backgrounds to showcase the blue glass elements.
- **Blue Gradients**: Smooth gradients from light blue to deep blue create depth and dimension.

## 2. Brand Identity & Palette

### Primary Colors (The "Quantum" Vibe)
- **Light Blue**: `#A8C5FF` to `#6B9EFF` (Light gradient start)
- **Royal Blue**: `#3B7CFF` to `#0052FF` (Deep gradient end)
- **Background**: `#FFFFFF` to `#F8FAFC` (Clean, minimal backgrounds)

### Gradients
Use gradients to create the blue glass effect.
- **Glass Blue**: `linear-gradient(135deg, #A8C5FF 0%, #0052FF 100%)` (Main glass fill)
- **Soft Shadow**: `0 8px 32px rgba(0, 82, 255, 0.2)` (Blue-tinted shadow for depth)

## 3. Implementation Guidelines

### Web / CSS Implementation

The standard "Quantum Glass" class structure:

```css
.quantum-glass {
  /* The Blue Glass Effect */
  background: linear-gradient(135deg, #A8C5FF 0%, #0052FF 100%);
  backdrop-filter: blur(20px);           /* The frosting */
  -webkit-backdrop-filter: blur(20px);   /* Safari support */

  /* Semi-transparent overlay for glass effect */
  position: relative;
  overflow: hidden;

  /* Shape & Depth */
  border-radius: 20px;
  box-shadow:
    0 8px 32px rgba(0, 82, 255, 0.2),    /* Blue shadow */
    0 2px 8px rgba(0, 82, 255, 0.1),     /* Subtle lift */
    inset 0 0 0 1px rgba(255, 255, 255, 0.2); /* Inner light edge */
}

/* Glass shine overlay */
.quantum-glass::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 50%;
  background: linear-gradient(180deg, rgba(255, 255, 255, 0.3) 0%, transparent 100%);
  border-radius: 20px 20px 0 0;
}
```

### Typography
- **Headings**: Sans-serif, clean, modern (e.g., Inter, Roboto). White color for contrast on blue glass.
- **Body**: White (`rgba(255,255,255, 0.95)`) or very light blue for readability on blue glass backgrounds.

## 4. Image Generation Prompts

When generating assets (banners, icons, posters) for Quantum Film, use this prompt structure:

**Base Structure:**
> [Subject], glassmorphism style, frosted glass texture, blue gradient fill from light blue to deep blue, white or light gray background, soft blue shadows, 3d render, clean and minimal, highly detailed, floating elements.

**Keywords to Mix & Match:**
- **Texture**: `frosted glass`, `smooth glass surface`, `translucent blue glass`, `glossy finish`.
- **Lighting**: `soft diffused lighting`, `subtle highlights`, `top lighting`, `clean studio lighting`.
- **Colors**: `blue gradient (light blue #A8C5FF to royal blue #0052FF)`, `white background`, `soft blue shadows`.
- **Vibe**: `modern`, `clean`, `minimal`, `premium`, `tech-forward`.

**Example Prompt for Icon:**
> A 3D icon of a shield, glassmorphism style, frosted glass texture with blue gradient fill from light blue to royal blue, floating on white background, soft blue shadow beneath, clean minimal style, 8k, c4d render.

**Example Prompt for Storefront:**
> Modern phone protection film store signage, glassmorphism design, blue gradient glass elements, Chinese text "量子膜", clean white background, premium look, 3d render, store front view.

## 5. Usage Checklist
- [ ] Does the element have a blue gradient fill (light to deep blue)?
- [ ] Is there a frosted glass texture with blur effect?
- [ ] Are elements floating with soft blue shadows?
- [ ] Is the content (text/icons) white or very light for contrast?
- [ ] Is the background clean and light (white/light gray)?
- [ ] Does it convey a premium, modern tech aesthetic?
