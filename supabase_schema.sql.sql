-- Tabel Buku Induk Siswa
create table if not exists public.siswa (
  id uuid primary key default gen_random_uuid(),
  nisn text unique not null,
  nama_lengkap text not null,
  rombel text not null,
  jenis_kelamin text check (jenis_kelamin in ('L', 'P')),
  tempat_lahir text,
  tanggal_lahir date,
  alamat text,
  nama_ortu text,
  status_aktif text default 'Aktif',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Tabel Buku Induk Guru
create table if not exists public.guru (
  id uuid primary key default gen_random_uuid(),
  nip_nuptk text unique not null,
  nama_lengkap text not null,
  jabatan text not null,
  no_hp text,
  status_aktif text default 'Aktif',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Aktifkan Row Level Security (RLS)
alter table public.siswa enable row level security;
alter table public.guru enable row level security;

-- Kebijakan awal (sesuaikan dengan kebutuhan auth sekolah Anda)
create policy "Allow read siswa" on public.siswa for select using (true);
create policy "Allow insert siswa" on public.siswa for insert with check (true);
create policy "Allow update siswa" on public.siswa for update using (true);
create policy "Allow delete siswa" on public.siswa for delete using (true);

create policy "Allow read guru" on public.guru for select using (true);
create policy "Allow insert guru" on public.guru for insert with check (true);
create policy "Allow update guru" on public.guru for update using (true);
create policy "Allow delete guru" on public.guru for delete using (true);