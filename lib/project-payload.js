// Turns an admin form payload into a clean `projects` row.
// Shared by POST /api/admin/projects and PUT /api/admin/projects/[id].

const VALID_CATEGORIES = ['fullstack', 'frontend']

// Accepts an array, or a string split on `separator`; trims and drops blanks.
function toList(value, separator) {
  const items = Array.isArray(value) ? value : String(value ?? '').split(separator)
  return items.map((s) => String(s).trim()).filter(Boolean)
}

export function sanitizeProject(body) {
  const title = String(body?.title ?? '').trim()
  if (!title) return { error: 'Title is required.' }

  return {
    row: {
      title,
      badge: String(body?.badge ?? '').trim() || null,
      description: String(body?.description ?? '').trim() || null,
      highlights: toList(body?.highlights, '\n'),
      tech: toList(body?.tech, ','),
      link: String(body?.link ?? '').trim() || null,
      github: String(body?.github ?? '').trim() || null,
      images: Array.isArray(body?.images) ? toList(body.images) : [],
      category: VALID_CATEGORIES.includes(body?.category) ? body.category : 'fullstack',
      featured: body?.featured !== false,
      sort_order: Number.isFinite(Number(body?.sort_order)) ? Number(body.sort_order) : 0,
    },
  }
}
