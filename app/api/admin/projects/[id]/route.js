import { getSupabaseAdmin } from '@/lib/supabase/admin'
import { sanitizeProject } from '@/lib/project-payload'

export async function PUT(req, { params }) {
  const { id } = await params
  let body
  try {
    body = await req.json()
  } catch {
    return Response.json({ error: 'Invalid JSON.' }, { status: 400 })
  }

  const { row, error: validationError } = sanitizeProject(body)
  if (validationError) {
    return Response.json({ error: validationError }, { status: 400 })
  }

  const supabase = getSupabaseAdmin()
  const { data, error } = await supabase
    .from('projects')
    .update(row)
    .eq('id', id)
    .select()
    .single()

  if (error) return Response.json({ error: error.message }, { status: 500 })
  return Response.json({ project: data })
}

export async function DELETE(req, { params }) {
  const { id } = await params
  const supabase = getSupabaseAdmin()
  const { error } = await supabase.from('projects').delete().eq('id', id)

  if (error) return Response.json({ error: error.message }, { status: 500 })
  return Response.json({ ok: true })
}
