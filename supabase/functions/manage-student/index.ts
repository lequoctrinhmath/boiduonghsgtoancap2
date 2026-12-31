// Supabase Edge Function: manage-student
// Chỉ Giáo viên (role = 'admin') mới có quyền tạo, sửa mật khẩu hoặc xóa tài khoản học sinh.

import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

const STUDENT_DOMAIN = 'student.toanthaytrinh.local'

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const supabaseUrl = Deno.env.get('SUPABASE_URL')!
    const anonKey = Deno.env.get('SUPABASE_ANON_KEY')!
    const serviceRoleKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!

    const authHeader = req.headers.get('Authorization')
    if (!authHeader) {
      return new Response(JSON.stringify({ error: 'Thiếu token xác thực' }), {
        status: 401,
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      })
    }

    // 1. Xác thực người gọi từ JWT và kiểm tra quyền admin trong bảng profiles
    const callerClient = createClient(supabaseUrl, anonKey, {
      global: { headers: { Authorization: authHeader } },
    })
    const {
      data: { user: caller },
      error: callerError,
    } = await callerClient.auth.getUser()

    if (callerError || !caller) {
      return new Response(JSON.stringify({ error: 'Phiên đăng nhập không hợp lệ' }), {
        status: 401,
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      })
    }

    const adminClient = createClient(supabaseUrl, serviceRoleKey)
    const { data: callerProfile, error: callerProfileErr } = await callerClient
      .from('profiles')
      .select('role, is_active')
      .eq('id', caller.id)
      .single()

    if (callerProfileErr) {
      return new Response(
        JSON.stringify({ error: `Lỗi kiểm tra quyền: ${callerProfileErr.message}` }),
        {
          status: 403,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        }
      )
    }

    if (!callerProfile || callerProfile.role !== 'admin' || !callerProfile.is_active) {
      return new Response(JSON.stringify({ error: 'Chỉ giáo viên (Admin) mới có quyền thực hiện' }), {
        status: 403,
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      })
    }

    const body = await req.json()
    const { action } = body

    // 2. Tạo tài khoản học sinh mới
    if (action === 'create') {
      const { username, password, full_name, class_name, grade_id } = body
      if (!username || !password || !full_name) {
        return new Response(JSON.stringify({ error: 'Thiếu tên đăng nhập, mật khẩu hoặc họ tên' }), {
          status: 400,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        })
      }

      const cleanUsername = username.trim().toLowerCase()
      const internalEmail = `${cleanUsername}@${STUDENT_DOMAIN}`

      const { data: created, error: createErr } = await adminClient.auth.admin.createUser({
        email: internalEmail,
        password,
        email_confirm: true,
        user_metadata: { full_name, role: 'student' },
      })

      if (createErr) {
        return new Response(JSON.stringify({ error: createErr.message }), {
          status: 400,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        })
      }

      const { error: profileErr } = await adminClient.from('profiles').insert({
        id: created.user.id,
        username: cleanUsername,
        full_name: full_name.trim(),
        role: 'student',
        class_name: class_name?.trim() || null,
        grade_id: grade_id || null,
        is_active: true,
      })

      if (profileErr) {
        await adminClient.auth.admin.deleteUser(created.user.id)
        return new Response(JSON.stringify({ error: profileErr.message }), {
          status: 400,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        })
      }

      return new Response(JSON.stringify({ success: true, userId: created.user.id }), {
        status: 200,
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      })
    }

    // 3. Cập nhật thông tin / đặt lại mật khẩu học sinh
    if (action === 'update') {
      const { student_id, full_name, class_name, is_active, new_password } = body
      if (!student_id) {
        return new Response(JSON.stringify({ error: 'Thiếu student_id' }), {
          status: 400,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        })
      }

      if (new_password) {
        const { error: pwdErr } = await adminClient.auth.admin.updateUserById(student_id, {
          password: new_password,
        })
        if (pwdErr) {
          return new Response(JSON.stringify({ error: pwdErr.message }), {
            status: 400,
            headers: { ...corsHeaders, 'Content-Type': 'application/json' },
          })
        }
      }

      const updates: Record<string, unknown> = { updated_at: new Date().toISOString() }
      if (typeof full_name === 'string') updates.full_name = full_name.trim()
      if (typeof class_name === 'string') updates.class_name = class_name.trim()
      if (typeof is_active === 'boolean') updates.is_active = is_active

      const { error: updErr } = await adminClient
        .from('profiles')
        .update(updates)
        .eq('id', student_id)
        .eq('role', 'student')

      if (updErr) {
        return new Response(JSON.stringify({ error: updErr.message }), {
          status: 400,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        })
      }

      return new Response(JSON.stringify({ success: true }), {
        status: 200,
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      })
    }

    // 4. Xóa tài khoản học sinh
    if (action === 'delete') {
      const { student_id } = body
      if (!student_id) {
        return new Response(JSON.stringify({ error: 'Thiếu student_id' }), {
          status: 400,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        })
      }

      const { error: delErr } = await adminClient.auth.admin.deleteUser(student_id)
      if (delErr) {
        return new Response(JSON.stringify({ error: delErr.message }), {
          status: 400,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        })
      }

      return new Response(JSON.stringify({ success: true }), {
        status: 200,
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      })
    }

    return new Response(JSON.stringify({ error: 'Hành động không hợp lệ' }), {
      status: 400,
      headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    })
  } catch (err) {
    return new Response(JSON.stringify({ error: (err as Error).message }), {
      status: 500,
      headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    })
  }
})
