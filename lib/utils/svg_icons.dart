/// Custom SVG icon library for Synapse.
/// Every icon is a hand-crafted SVG string rendered via flutter_svg.
/// All icons use white (#FFF) fills/strokes so they can be
/// re-colored at render time with a [ColorFilter].
class SynapseIcons {
  SynapseIcons._();

  // ───────── Brand ─────────
  static const synapseLogo = '''
<svg viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="24" cy="10" r="4" fill="#FFFFFF"/>
  <circle cx="10" cy="26" r="4" fill="#FFFFFF"/>
  <circle cx="38" cy="26" r="4" fill="#FFFFFF"/>
  <circle cx="16" cy="40" r="3.5" fill="#FFFFFF" opacity="0.7"/>
  <circle cx="32" cy="40" r="3.5" fill="#FFFFFF" opacity="0.7"/>
  <circle cx="24" cy="26" r="3" fill="#FFFFFF" opacity="0.6"/>
  <line x1="24" y1="10" x2="10" y2="26" stroke="#FFFFFF" stroke-width="1.8" opacity="0.5"/>
  <line x1="24" y1="10" x2="38" y2="26" stroke="#FFFFFF" stroke-width="1.8" opacity="0.5"/>
  <line x1="24" y1="10" x2="24" y2="26" stroke="#FFFFFF" stroke-width="1.8" opacity="0.5"/>
  <line x1="10" y1="26" x2="24" y2="26" stroke="#FFFFFF" stroke-width="1.8" opacity="0.5"/>
  <line x1="38" y1="26" x2="24" y2="26" stroke="#FFFFFF" stroke-width="1.8" opacity="0.5"/>
  <line x1="10" y1="26" x2="16" y2="40" stroke="#FFFFFF" stroke-width="1.8" opacity="0.4"/>
  <line x1="38" y1="26" x2="32" y2="40" stroke="#FFFFFF" stroke-width="1.8" opacity="0.4"/>
  <line x1="24" y1="26" x2="16" y2="40" stroke="#FFFFFF" stroke-width="1.8" opacity="0.4"/>
  <line x1="24" y1="26" x2="32" y2="40" stroke="#FFFFFF" stroke-width="1.8" opacity="0.4"/>
</svg>
''';

  // ───────── Navigation ─────────
  static const home = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M3 12L5 10M5 10L12 3L19 10M5 10V20C5 20.55 5.45 21 6 21H9M19 10L21 12M19 10V20C19 20.55 18.55 21 18 21H15M9 21C9.55 21 10 20.55 10 20V16C10 15.45 10.45 15 11 15H13C13.55 15 14 15.45 14 16V20C14 20.55 14.45 21 15 21M9 21H15" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const chat = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M21 11.5C21 16.19 16.97 20 12 20C10.82 20 9.69 19.79 8.65 19.41L3 21L4.79 16.47C3.67 15.06 3 13.35 3 11.5C3 6.81 7.03 3 12 3C16.97 3 21 6.81 21 11.5Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="8.5" cy="11.5" r="1" fill="#FFFFFF"/>
  <circle cx="12" cy="11.5" r="1" fill="#FFFFFF"/>
  <circle cx="15.5" cy="11.5" r="1" fill="#FFFFFF"/>
</svg>
''';

  static const settings = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 15C13.66 15 15 13.66 15 12C15 10.34 13.66 9 12 9C10.34 9 9 10.34 9 12C9 13.66 10.34 15 12 15Z" stroke="#FFFFFF" stroke-width="2"/>
  <path d="M19.4 15C19.16 15.58 19.27 16.25 19.69 16.72L19.74 16.77C20.08 17.11 20.28 17.57 20.28 18.05C20.28 18.53 20.08 18.99 19.74 19.33C19.4 19.67 18.94 19.87 18.46 19.87C17.98 19.87 17.52 19.67 17.18 19.33L17.13 19.28C16.66 18.86 15.99 18.75 15.41 18.99C14.84 19.22 14.46 19.78 14.45 20.4V20.56C14.45 21.56 13.64 22.37 12.64 22.37H11.36C10.36 22.37 9.55 21.56 9.55 20.56V20.45C9.53 19.81 9.12 19.24 8.52 19.02C7.94 18.78 7.27 18.89 6.8 19.31L6.75 19.36C6.41 19.7 5.95 19.9 5.47 19.9C4.99 19.9 4.53 19.7 4.19 19.36C3.85 19.02 3.65 18.56 3.65 18.08C3.65 17.6 3.85 17.14 4.19 16.8L4.24 16.75C4.66 16.28 4.77 15.61 4.53 15.03C4.3 14.46 3.74 14.08 3.12 14.07H3C2 14.07 1.19 13.26 1.19 12.26V10.98C1.19 9.98 2 9.17 3 9.17H3.07C3.71 9.15 4.28 8.74 4.5 8.14C4.74 7.56 4.63 6.89 4.21 6.42L4.16 6.37C3.82 6.03 3.62 5.57 3.62 5.09C3.62 4.61 3.82 4.15 4.16 3.81C4.5 3.47 4.96 3.27 5.44 3.27C5.92 3.27 6.38 3.47 6.72 3.81L6.77 3.86C7.24 4.28 7.91 4.39 8.49 4.15H8.56C9.13 3.92 9.51 3.36 9.52 2.74V2.56C9.52 1.56 10.33 0.75 11.33 0.75H12.61C13.61 0.75 14.42 1.56 14.42 2.56V2.67C14.43 3.31 14.84 3.88 15.44 4.1C16.02 4.34 16.69 4.23 17.16 3.81L17.21 3.76C17.55 3.42 18.01 3.22 18.49 3.22C18.97 3.22 19.43 3.42 19.77 3.76C20.11 4.1 20.31 4.56 20.31 5.04C20.31 5.52 20.11 5.98 19.77 6.32L19.72 6.37C19.3 6.84 19.19 7.51 19.43 8.09V8.16C19.66 8.73 20.22 9.11 20.84 9.12H21C22 9.12 22.81 9.93 22.81 10.93V12.21C22.81 13.21 22 14.02 21 14.02H20.89C20.25 14.03 19.68 14.44 19.4 15Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const profile = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M20 21V19C20 17.94 19.58 16.92 18.83 16.17C18.08 15.42 17.06 15 16 15H8C6.94 15 5.92 15.42 5.17 16.17C4.42 16.92 4 17.94 4 19V21" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="12" cy="7" r="4" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  // ───────── Actions ─────────
  static const send = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M22 2L11 13" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M22 2L15 22L11 13L2 9L22 2Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const copy = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect x="9" y="9" width="13" height="13" rx="3" stroke="#FFFFFF" stroke-width="2"/>
  <path d="M5 15H4C2.9 15 2 14.1 2 13V4C2 2.9 2.9 2 4 2H13C14.1 2 15 2.9 15 4V5" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const trash = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M3 6H5H21" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M8 6V4C8 3.47 8.21 2.96 8.59 2.59C8.96 2.21 9.47 2 10 2H14C14.53 2 15.04 2.21 15.41 2.59C15.79 2.96 16 3.47 16 4V6M19 6V20C19 20.53 18.79 21.04 18.41 21.41C18.04 21.79 17.53 22 17 22H7C6.47 22 5.96 21.79 5.59 21.41C5.21 21.04 5 20.53 5 20V6H19Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <line x1="10" y1="11" x2="10" y2="17" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="14" y1="11" x2="14" y2="17" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const close = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <line x1="18" y1="6" x2="6" y2="18" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="6" y1="6" x2="18" y2="18" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const edit = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M11 4H4C3.47 4 2.96 4.21 2.59 4.59C2.21 4.96 2 5.47 2 6V20C2 20.53 2.21 21.04 2.59 21.41C2.96 21.79 3.47 22 4 22H18C18.53 22 19.04 21.79 19.41 21.41C19.79 21.04 20 20.53 20 20V13" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M18.5 2.5C18.89 2.11 19.42 1.89 19.97 1.89C20.52 1.89 21.05 2.11 21.44 2.5C21.83 2.89 22.05 3.42 22.05 3.97C22.05 4.52 21.83 5.05 21.44 5.44L12 14.88L8 15.88L9 11.88L18.5 2.5Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const search = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="11" cy="11" r="8" stroke="#FFFFFF" stroke-width="2"/>
  <line x1="21" y1="21" x2="16.65" y2="16.65" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const refresh = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M23 4V10H17" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M1 20V14H7" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M3.51 9C4.02 7.57 4.85 6.28 5.93 5.23C7.02 4.19 8.33 3.42 9.76 3C11.19 2.58 12.7 2.51 14.16 2.81C15.63 3.11 16.99 3.76 18.15 4.71L23 10M1 14L5.85 19.29C7.01 20.24 8.37 20.89 9.84 21.19C11.3 21.49 12.81 21.42 14.24 21C15.67 20.58 16.98 19.81 18.07 18.77C19.15 17.72 19.98 16.43 20.49 15" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const arrowBack = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <line x1="19" y1="12" x2="5" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <polyline points="12,19 5,12 12,5" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const plus = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <line x1="12" y1="5" x2="12" y2="19" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="5" y1="12" x2="19" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const chevronRight = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <polyline points="9,18 15,12 9,6" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const chevronDown = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <polyline points="6,9 12,15 18,9" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const logout = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M9 21H5C4.47 21 3.96 20.79 3.59 20.41C3.21 20.04 3 19.53 3 19V5C3 4.47 3.21 3.96 3.59 3.59C3.96 3.21 4.47 3 5 3H9" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <polyline points="16,17 21,12 16,7" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <line x1="21" y1="12" x2="9" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  // ───────── Settings & Controls ─────────
  static const aiBrain = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 2C9.5 2 7.5 4 7.5 6.5C7.5 6.5 5 7 4 9C3 11 4 13 4 13C3 14 2 16 3.5 18C5 20 7 20 7 20C7 21.1 7.9 22 9 22H15C16.1 22 17 21.1 17 20C17 20 19 20 20.5 18C22 16 21 14 20 13C20 13 21 11 20 9C19 7 16.5 6.5 16.5 6.5C16.5 4 14.5 2 12 2Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="9" cy="10" r="1" fill="#FFFFFF"/>
  <circle cx="15" cy="10" r="1" fill="#FFFFFF"/>
  <line x1="12" y1="8" x2="12" y2="16" stroke="#FFFFFF" stroke-width="1.5" opacity="0.6"/>
  <line x1="9" y1="10" x2="15" y2="14" stroke="#FFFFFF" stroke-width="1.5" opacity="0.6"/>
  <line x1="15" y1="10" x2="9" y2="14" stroke="#FFFFFF" stroke-width="1.5" opacity="0.6"/>
  <circle cx="12" cy="14" r="1" fill="#FFFFFF" opacity="0.8"/>
</svg>
''';

  static const temperature = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M14 14.76V3.5C14 2.67 13.33 2 12.5 2H11.5C10.67 2 10 2.67 10 3.5V14.76C8.79 15.45 8 16.74 8 18.2C8 20.3 9.69 22 11.8 22H12.2C14.31 22 16 20.3 16 18.2C16 16.74 15.21 15.45 14 14.76Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <circle cx="12" cy="18" r="2" fill="#FFFFFF" opacity="0.8"/>
  <line x1="12" y1="16" x2="12" y2="8" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" opacity="0.6"/>
  <line x1="17" y1="6" x2="15" y2="6" stroke="#FFFFFF" stroke-width="1.5" stroke-linecap="round" opacity="0.5"/>
  <line x1="17" y1="9" x2="15" y2="9" stroke="#FFFFFF" stroke-width="1.5" stroke-linecap="round" opacity="0.5"/>
  <line x1="17" y1="12" x2="15" y2="12" stroke="#FFFFFF" stroke-width="1.5" stroke-linecap="round" opacity="0.5"/>
</svg>
''';

  static const tokens = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <ellipse cx="12" cy="7" rx="8" ry="4" stroke="#FFFFFF" stroke-width="2"/>
  <path d="M4 7V12C4 14.21 7.58 16 12 16C16.42 16 20 14.21 20 12V7" stroke="#FFFFFF" stroke-width="2"/>
  <path d="M4 12V17C4 19.21 7.58 21 12 21C16.42 21 20 19.21 20 17V12" stroke="#FFFFFF" stroke-width="2"/>
</svg>
''';

  static const modelCube = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M21 16V8C21 7.47 20.73 6.96 20.28 6.63L13 2.26C12.39 1.91 11.61 1.91 11 2.26L3.72 6.63C3.27 6.96 3 7.47 3 8V16C3 16.53 3.27 17.04 3.72 17.37L11 21.74C11.61 22.09 12.39 22.09 13 21.74L20.28 17.37C20.73 17.04 21 16.53 21 16Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <line x1="3.27" y1="6.96" x2="12" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" opacity="0.6"/>
  <line x1="12" y1="22" x2="12" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" opacity="0.6"/>
  <line x1="20.73" y1="6.96" x2="12" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" opacity="0.6"/>
</svg>
''';

  static const key = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M21 2L19 4M11.39 11.61C12.32 12.54 12.88 13.77 12.88 15.12C12.88 17.87 10.63 20.12 7.88 20.12C5.13 20.12 2.88 17.87 2.88 15.12C2.88 12.37 5.13 10.12 7.88 10.12C9.23 10.12 10.46 10.68 11.39 11.61ZM11.39 11.61L15.5 7.5M15.5 7.5L18.5 10.5L21 8L18 5L15.5 7.5Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const sun = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="12" cy="12" r="5" stroke="#FFFFFF" stroke-width="2"/>
  <line x1="12" y1="1" x2="12" y2="3" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="12" y1="21" x2="12" y2="23" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="4.22" y1="4.22" x2="5.64" y2="5.64" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="18.36" y1="18.36" x2="19.78" y2="19.78" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="1" y1="12" x2="3" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="21" y1="12" x2="23" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="4.22" y1="19.78" x2="5.64" y2="18.36" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="18.36" y1="5.64" x2="19.78" y2="4.22" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const moon = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M21 12.79C20.87 14.47 20.23 16.06 19.17 17.36C18.1 18.67 16.67 19.62 15.05 20.1C13.43 20.57 11.71 20.55 10.1 20.02C8.5 19.5 7.1 18.5 6.07 17.16C5.05 15.82 4.46 14.2 4.37 12.52C4.28 10.84 4.7 9.17 5.57 7.73C6.44 6.28 7.73 5.14 9.26 4.44C10.8 3.75 12.5 3.53 14.15 3.82C13.1 5.15 12.57 6.8 12.63 8.48C12.69 10.17 13.34 11.78 14.47 13.04C15.6 14.3 17.14 15.12 18.82 15.37C20.49 15.62 21.2 15.19 21 12.79Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const shield = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 22C12 22 20 18 20 12V5L12 2L4 5V12C4 18 12 22 12 22Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <polyline points="9,12 11,14 15,10" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const exportArrow = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M21 15V19C21 19.53 20.79 20.04 20.41 20.41C20.04 20.79 19.53 21 19 21H5C4.47 21 3.96 20.79 3.59 20.41C3.21 20.04 3 19.53 3 19V15" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <polyline points="17,8 12,3 7,8" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <line x1="12" y1="3" x2="12" y2="15" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const globe = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="12" cy="12" r="10" stroke="#FFFFFF" stroke-width="2"/>
  <line x1="2" y1="12" x2="22" y2="12" stroke="#FFFFFF" stroke-width="2"/>
  <path d="M12 2C14.5 4.73 15.9 8.29 16 12C15.9 15.71 14.5 19.27 12 22C9.5 19.27 8.1 15.71 8 12C8.1 8.29 9.5 4.73 12 2Z" stroke="#FFFFFF" stroke-width="2"/>
</svg>
''';

  static const volume = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M11 5L6 9H2V15H6L11 19V5Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <path d="M15.54 8.46C16.48 9.4 17.01 10.67 17.01 12C17.01 13.33 16.48 14.6 15.54 15.54" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <path d="M19.07 4.93C20.94 6.8 22 9.35 22 12C22 14.65 20.94 17.2 19.07 19.07" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" opacity="0.6"/>
</svg>
''';

  static const sparkle = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 2L14.09 8.26L20 9.27L15.55 13.97L16.91 20L12 16.9L7.09 20L8.45 13.97L4 9.27L9.91 8.26L12 2Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const info = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="12" cy="12" r="10" stroke="#FFFFFF" stroke-width="2"/>
  <line x1="12" y1="16" x2="12" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <circle cx="12" cy="8" r="0.5" fill="#FFFFFF" stroke="#FFFFFF" stroke-width="1"/>
</svg>
''';

  static const help = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="12" cy="12" r="10" stroke="#FFFFFF" stroke-width="2"/>
  <path d="M9.09 9C9.33 8.33 9.81 7.78 10.43 7.43C11.06 7.08 11.78 6.95 12.48 7.07C13.18 7.19 13.82 7.55 14.27 8.08C14.73 8.61 14.98 9.28 14.97 9.97C14.97 12 11.97 12 11.97 12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <circle cx="12" cy="17" r="0.5" fill="#FFFFFF" stroke="#FFFFFF" stroke-width="1"/>
</svg>
''';

  static const check = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="12" cy="12" r="10" stroke="#FFFFFF" stroke-width="2"/>
  <polyline points="8,12 11,15 16,9" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const warning = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M10.29 3.86L1.82 18C1.64 18.32 1.55 18.68 1.55 19.04C1.56 19.41 1.66 19.77 1.84 20.08C2.03 20.39 2.29 20.65 2.61 20.82C2.92 21 3.28 21.09 3.65 21.09H20.58C20.95 21.09 21.31 21 21.62 20.82C21.94 20.65 22.2 20.39 22.39 20.08C22.57 19.77 22.67 19.41 22.68 19.04C22.68 18.68 22.59 18.32 22.41 18L13.94 3.86C13.75 3.56 13.49 3.31 13.18 3.14C12.88 2.97 12.53 2.88 12.17 2.88C11.82 2.88 11.47 2.97 11.16 3.14C10.85 3.31 10.6 3.56 10.41 3.86H10.29Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <line x1="12" y1="9" x2="12" y2="13" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <circle cx="12" cy="17" r="0.5" fill="#FFFFFF" stroke="#FFFFFF" stroke-width="1"/>
</svg>
''';

  static const email = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect x="2" y="4" width="20" height="16" rx="3" stroke="#FFFFFF" stroke-width="2"/>
  <polyline points="22,7 12,14 2,7" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const eye = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M1 12C1 12 5 4 12 4C19 4 23 12 23 12C23 12 19 20 12 20C5 20 1 12 1 12Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="12" cy="12" r="3" stroke="#FFFFFF" stroke-width="2"/>
</svg>
''';

  static const eyeOff = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M17.94 17.94C16.23 19.24 14.15 19.99 12 20C5 20 1 12 1 12C2.24 9.68 3.97 7.63 6.06 6.06M9.9 4.24C10.59 4.08 11.29 4 12 4C19 4 23 12 23 12C22.39 13.13 21.69 14.21 20.88 15.2" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <path d="M14.12 14.12C13.56 14.72 12.78 15.08 11.95 15.1C11.12 15.12 10.33 14.8 9.74 14.21C9.15 13.62 8.83 12.83 8.85 12C8.87 11.17 9.23 10.39 9.83 9.83" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="1" y1="1" x2="23" y2="23" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const google = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M22.56 12.25C22.56 11.47 22.49 10.72 22.36 10H12V14.26H17.92C17.66 15.63 16.88 16.79 15.71 17.56V20.34H19.28C21.36 18.42 22.56 15.6 22.56 12.25Z" fill="#FFFFFF" opacity="0.9"/>
  <path d="M12 23C14.97 23 17.46 22.02 19.28 20.34L15.71 17.56C14.73 18.23 13.48 18.63 12 18.63C9.14 18.63 6.71 16.69 5.84 14.09H2.18V16.95C3.99 20.53 7.7 23 12 23Z" fill="#FFFFFF" opacity="0.75"/>
  <path d="M5.84 14.09C5.62 13.42 5.49 12.71 5.49 12C5.49 11.29 5.62 10.58 5.84 9.91V7.05H2.18C1.43 8.57 1 10.24 1 12C1 13.76 1.43 15.43 2.18 16.95L5.84 14.09Z" fill="#FFFFFF" opacity="0.6"/>
  <path d="M12 5.38C13.62 5.38 15.06 5.94 16.21 7.02L19.36 3.87C17.45 2.09 14.97 1 12 1C7.7 1 3.99 3.47 2.18 7.05L5.84 9.91C6.71 7.31 9.14 5.38 12 5.38Z" fill="#FFFFFF" opacity="0.85"/>
</svg>
''';

  static const chart = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect x="3" y="12" width="4" height="9" rx="1" stroke="#FFFFFF" stroke-width="2"/>
  <rect x="10" y="6" width="4" height="15" rx="1" stroke="#FFFFFF" stroke-width="2"/>
  <rect x="17" y="3" width="4" height="18" rx="1" stroke="#FFFFFF" stroke-width="2"/>
</svg>
''';

  static const clock = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="12" cy="12" r="10" stroke="#FFFFFF" stroke-width="2"/>
  <polyline points="12,6 12,12 16,14" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const lightning = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <polygon points="13,2 3,14 12,14 11,22 21,10 12,10 13,2" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const textIcon = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <polyline points="4,7 4,4 20,4 20,7" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <line x1="12" y1="4" x2="12" y2="20" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="8" y1="20" x2="16" y2="20" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const palette = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 2C6.48 2 2 6.48 2 12C2 17.52 6.48 22 12 22C12.76 22 13.39 21.37 13.39 20.61C13.39 20.26 13.26 19.94 13.04 19.7C12.83 19.46 12.71 19.15 12.71 18.78C12.71 18.02 13.34 17.39 14.1 17.39H16C19.31 17.39 22 14.7 22 11.39C22 6.2 17.52 2 12 2Z" stroke="#FFFFFF" stroke-width="2"/>
  <circle cx="7.5" cy="10.5" r="1.5" fill="#FFFFFF" opacity="0.8"/>
  <circle cx="10.5" cy="7" r="1.5" fill="#FFFFFF" opacity="0.8"/>
  <circle cx="15" cy="7" r="1.5" fill="#FFFFFF" opacity="0.8"/>
  <circle cx="18" cy="10.5" r="1.5" fill="#FFFFFF" opacity="0.8"/>
</svg>
''';

  static const memory = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <rect x="5" y="5" width="14" height="14" rx="2" stroke="#FFFFFF" stroke-width="2"/>
  <rect x="9" y="9" width="6" height="6" rx="1" fill="#FFFFFF" opacity="0.6"/>
  <line x1="9" y1="1" x2="9" y2="5" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="15" y1="1" x2="15" y2="5" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="9" y1="19" x2="9" y2="23" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="15" y1="19" x2="15" y2="23" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="1" y1="9" x2="5" y2="9" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="1" y1="15" x2="5" y2="15" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="19" y1="9" x2="23" y2="9" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="19" y1="15" x2="23" y2="15" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const connection = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M10 13C10.87 14.08 12.07 14.85 13.43 15.19C14.79 15.53 16.22 15.43 17.52 14.9C18.82 14.37 19.92 13.44 20.67 12.25C21.41 11.06 21.76 9.67 21.68 8.27C21.59 6.87 21.07 5.53 20.19 4.44C19.31 3.35 18.12 2.56 16.77 2.18C15.42 1.81 13.99 1.87 12.68 2.36C11.36 2.85 10.23 3.74 9.44 4.9" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <path d="M14 11C13.13 9.92 11.93 9.15 10.57 8.81C9.21 8.47 7.78 8.57 6.48 9.1C5.18 9.63 4.08 10.56 3.33 11.75C2.59 12.94 2.24 14.33 2.32 15.73C2.41 17.13 2.93 18.47 3.81 19.56C4.69 20.65 5.88 21.44 7.23 21.82C8.58 22.19 10.01 22.13 11.32 21.64C12.64 21.15 13.77 20.26 14.56 19.1" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

  static const tone = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M12 1C12 1 14.5 5 14.5 8.5C14.5 10.16 13.88 11.75 12.76 12.93C11.64 14.11 10.12 14.78 8.5 14.78C8.5 14.78 9 18 12 20C15 22 19 20 19 16V4L12 1Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''';

  static const slider = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <line x1="4" y1="6" x2="20" y2="6" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="4" y1="12" x2="20" y2="12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <line x1="4" y1="18" x2="20" y2="18" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>
  <circle cx="8" cy="6" r="2.5" fill="#FFFFFF"/>
  <circle cx="16" cy="12" r="2.5" fill="#FFFFFF"/>
  <circle cx="11" cy="18" r="2.5" fill="#FFFFFF"/>
</svg>
''';

  static const camera = '''
<svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M23 19C23 19.53 22.79 20.04 22.41 20.41C22.04 20.79 21.53 21 21 21H3C2.47 21 1.96 20.79 1.59 20.41C1.21 20.04 1 19.53 1 19V8C1 7.47 1.21 6.96 1.59 6.59C1.96 6.21 2.47 6 3 6H7L9 3H15L17 6H21C21.53 6 22.04 6.21 22.41 6.59C22.79 6.96 23 7.47 23 8V19Z" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="12" cy="13" r="4" stroke="#FFFFFF" stroke-width="2"/>
</svg>
''';

  // ───────── Empty-state illustration ─────────
  static const emptyChat = '''
<svg viewBox="0 0 200 200" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="100" cy="100" r="80" fill="#FFFFFF" opacity="0.05"/>
  <circle cx="100" cy="100" r="60" fill="#FFFFFF" opacity="0.05"/>
  <path d="M140 90C140 73.43 123.14 60 102.5 60C81.86 60 65 73.43 65 90C65 106.57 81.86 120 102.5 120C106.5 120 110.4 119.5 114 118.5L135 128L130 112C136.3 106 140 98.5 140 90Z" stroke="#FFFFFF" stroke-width="3" opacity="0.3" stroke-linecap="round" stroke-linejoin="round"/>
  <circle cx="85" cy="90" r="4" fill="#FFFFFF" opacity="0.4"/>
  <circle cx="102.5" cy="90" r="4" fill="#FFFFFF" opacity="0.4"/>
  <circle cx="120" cy="90" r="4" fill="#FFFFFF" opacity="0.4"/>
  <path d="M55 65L45 55" stroke="#FFFFFF" stroke-width="2" opacity="0.2" stroke-linecap="round"/>
  <path d="M150 70L158 62" stroke="#FFFFFF" stroke-width="2" opacity="0.2" stroke-linecap="round"/>
  <path d="M70 140L62 148" stroke="#FFFFFF" stroke-width="2" opacity="0.2" stroke-linecap="round"/>
  <circle cx="45" cy="130" r="3" fill="#FFFFFF" opacity="0.15"/>
  <circle cx="155" cy="45" r="4" fill="#FFFFFF" opacity="0.15"/>
  <circle cx="160" cy="140" r="2" fill="#FFFFFF" opacity="0.1"/>
</svg>
''';

  static const emptyData = '''
<svg viewBox="0 0 200 200" fill="none" xmlns="http://www.w3.org/2000/svg">
  <circle cx="100" cy="100" r="80" fill="#FFFFFF" opacity="0.05"/>
  <rect x="60" y="50" width="80" height="100" rx="8" stroke="#FFFFFF" stroke-width="3" opacity="0.3"/>
  <rect x="60" y="50" width="80" height="25" rx="8" fill="#FFFFFF" opacity="0.1"/>
  <line x1="75" y1="90" x2="125" y2="90" stroke="#FFFFFF" stroke-width="2" opacity="0.2" stroke-linecap="round"/>
  <line x1="75" y1="105" x2="115" y2="105" stroke="#FFFFFF" stroke-width="2" opacity="0.2" stroke-linecap="round"/>
  <line x1="75" y1="120" x2="105" y2="120" stroke="#FFFFFF" stroke-width="2" opacity="0.2" stroke-linecap="round"/>
  <line x1="75" y1="135" x2="95" y2="135" stroke="#FFFFFF" stroke-width="2" opacity="0.15" stroke-linecap="round"/>
  <circle cx="100" cy="62" r="5" fill="#FFFFFF" opacity="0.25"/>
  <circle cx="48" cy="75" r="3" fill="#FFFFFF" opacity="0.1"/>
  <circle cx="155" cy="85" r="4" fill="#FFFFFF" opacity="0.12"/>
</svg>
''';
}