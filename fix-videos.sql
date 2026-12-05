-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run.
-- It lets the "videos" bucket accept videos as well as photos.
update storage.buckets
set
  public = true,
  allowed_mime_types = array[
    'video/mp4', 'video/webm', 'video/ogg', 'video/quicktime',
    'image/jpeg', 'image/png', 'image/webp', 'image/gif'
  ],
  file_size_limit = 52428800            -- 50 MB, matches MAX_MB in index.html
where id = 'videos';

-- check it worked: should show the video types and 52428800
select id, allowed_mime_types, file_size_limit from storage.buckets where id = 'videos';
