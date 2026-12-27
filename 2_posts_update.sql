-- Run once in Supabase > SQL Editor. Adds description extras to clubs and student work.
alter table posts add column if not exists join_info text;
alter table posts add column if not exists link text;
alter table posts add column if not exists image text;
-- tidy posts made before this update
update posts set image = body, body = '' where image is null and body like 'data:image/%';
update posts set link = body, body = '' where link is null and type = 'works' and body like 'http%';
