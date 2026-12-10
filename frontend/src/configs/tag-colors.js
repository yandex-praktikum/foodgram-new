/** Tag UI colors by slug — API returns only id/name/slug. */
const TAG_COLORS = {
  breakfast: '#E26C2D',
  lunch: '#49B64E',
  dinner: '#8775D2',
};

export function colorForTagSlug(slug) {
  return TAG_COLORS[slug] || '#4A61DD';
}

export default TAG_COLORS;
