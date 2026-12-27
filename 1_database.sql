-- OppHub database: paste ALL of this into Supabase > SQL Editor and press Run.
-- Paste all of this into Supabase > SQL Editor and press Run (once).
create table if not exists opportunities (
  id bigint generated always as identity primary key,
  kind text not null check (kind in ('research','internship','competition','programs')),
  title text not null, subject text, scope text not null check (scope in ('National','International')),
  deadline date, requirements text, cost text, link text not null
);
create table if not exists posts (  -- clubs and student work
  id bigint generated always as identity primary key,
  type text not null check (type in ('clubs','works')),
  title text not null, body text not null,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  approved boolean not null default false
);
create table if not exists likes (
  target text not null,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  primary key (target, user_id)
);
create table if not exists comments (
  id bigint generated always as identity primary key,
  target text not null, body text not null check (char_length(body) <= 500),
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  approved boolean not null default false
);
alter table opportunities enable row level security;
alter table posts enable row level security;
alter table likes enable row level security;
alter table comments enable row level security;
drop policy if exists "anyone reads" on opportunities;
create policy "anyone reads" on opportunities for select using (true);
drop policy if exists "read approved" on posts;
create policy "read approved" on posts for select using (approved or user_id = auth.uid());
drop policy if exists "add, waiting" on posts;
create policy "add, waiting" on posts for insert to authenticated with check (user_id = auth.uid() and not approved);
drop policy if exists "read likes" on likes;
create policy "read likes" on likes for select using (true);
drop policy if exists "like" on likes;
create policy "like" on likes for insert to authenticated with check (user_id = auth.uid());
drop policy if exists "unlike" on likes;
create policy "unlike" on likes for delete to authenticated using (user_id = auth.uid());
drop policy if exists "read approved" on comments;
create policy "read approved" on comments for select using (approved or user_id = auth.uid());
drop policy if exists "add, waiting" on comments;
create policy "add, waiting" on comments for insert to authenticated with check (user_id = auth.uid() and not approved);

-- REPLACES everything in the opportunities table. Paste all of it into Supabase SQL Editor and Run.
-- null deadline = no confirmed date. Check each link before students rely on it.
begin;
delete from opportunities;
insert into opportunities (kind,title,subject,scope,deadline,requirements,cost,link) values
('internship','Stanford AIMI Summer Research Internship','AI and health','International','2027-02-01','Entering grades 9 to 12, strong programming','3,000 USD plus 50 USD fee. Need-based aid is for US residents','https://aimi.stanford.edu'),
('internship','Forage job simulations','careers','International',null,'Self-paced practice tasks from employers, not a real job. Check the age rule','Free','https://www.theforage.com'),
('internship','Springpod virtual work experience','careers','International',null,'Short online programmes. Check country and age rules on each one','Free','https://www.springpod.com'),
('internship','Seaside Sustainability remote internship','environment','International',null,'High school students, any nationality, part time','Check on the official page','https://www.seasidesustainability.org'),
('internship','Consult for Impact','business','International',null,'Students from any country','Check on the official page','https://www.consultforimpact.org'),
('internship','EnergyMag virtual internship','journalism and energy','International',null,'Age 16 and above, writing','Free, unpaid','https://www.energymag.com'),
('internship','Building-U high school internship','careers','International',null,'Grades 9 to 12, at least 3 months, rolling','Free','https://building-u.com'),
('internship','Medicine Encompassed internship','medicine','International',null,'Grades 9 to 12, worldwide','Free','https://www.medicineencompassed.org'),
('internship','Foreign Policy Research Institute internship','international affairs','International',null,'Usually grades 11 and 12. Confirm a remote place is offered','Free','https://www.fpri.org'),
('internship','MIT App Inventor virtual internship','coding','International',null,'Coding skills. Confirm the current round is open','Check on the official page','https://appinventor.mit.edu'),
('internship','Generation Human Rights internship (remote)','human rights','International',null,'Full-time high school students, 3 to 5 hours a week, summer 2027','Unpaid','https://www.generationhumanrights.org'),
('internship','Zooniverse research volunteering','science','International',null,'Online volunteering, not a formal internship','Free','https://www.zooniverse.org'),
('internship','Smithsonian Digital Volunteers','history','International',null,'Age 14 and above. Online volunteering','Free','https://transcription.si.edu'),
('internship','Missing Maps volunteering','geography','International',null,'Online mapping. Check the age rule','Free','https://www.missingmaps.org'),
('research','Non-Trivial research programme','research','International','2027-01-04','Check who can apply on the official page','Free','https://www.non-trivial.org/programs/overview'),
('research','NYAS Junior Academy','science','International',null,'Ages 13 to 17, strong English. Current round excludes Ethiopia; general applications open April 2027','Free','https://www.nyas.org/learning/high-school-research-programs/the-junior-academy/'),
('research','CrowdMath','maths','International',null,'High school and college students, online maths research','Free','https://artofproblemsolving.com/polymath'),
('research','Journal of Emerging Investigators','science','International',null,'Middle and high school. An adult submits the paper. Rolling','49 USD, waivers available','https://emerginginvestigators.org'),
('research','National High School Journal of Science','science','International',null,'High school research or review article. Rolling','Free standard review','https://nhsjs.com'),
('research','International Journal of High School Research','science','International',null,'High school students from any country. Rolling','Fee after acceptance, waivers or scholarships','https://ijhsr.terrajournals.org'),
('research','The Curieux Review','any subject','International',null,'Research or review article. Rolling','200 to 250 USD if accepted','https://curieuxacademicjournal.com'),
('research','The Concord Review','history','International',null,'Long history research essay','Submission fee, check official page','https://tcr.org'),
('research','Young Scientists Journal','science','International',null,'School students, rolling','No fee listed','https://ysjournal.com'),
('research','STEM Fellowship Journal','data science','International',null,'Student STEM and data writing','Check on the official page','https://journal.stemfellowship.org'),
('research','Journal of High School Science','science','International',null,'High school research','Check on the official page','https://jhss.scholasticahq.com'),
('research','Young Scientist (Vanderbilt)','science','International',null,'Student research. Check that submissions are open','No fee listed','https://www.vanderbilt.edu/cso/young-scientist/'),
('research','The Schola','humanities and social science','International',null,'High school students worldwide','Check on the official page','https://www.theschola.org'),
('research','Lumiere Research Scholar Program','research','International',null,'Mentored research. Ask about the need-based foundation places','Paid; free places for financial need','https://www.lumiere-education.com'),
('research','Veritas AI Fellowship','artificial intelligence','International',null,'Online mentored AI projects','Paid; ask about aid','https://www.veritasai.com'),
('research','Polygence research mentorship','any subject','International',null,'One to one online research','Paid; ask about aid','https://www.polygence.org'),
('competition','Technovation Girls 2027','coding','International','2027-03-11','Ages 8 to 18, teams of 1 to 5, Girls Track','Free','https://technovationchallenge.org'),
('competition','John Locke Global Essay Prize','writing','International',null,'Under 19. 2027 dates not posted','Free on time','https://www.johnlockeinstitute.com/essay-competition'),
('competition','Bow Seat Blue Planet Awareness Contest','art and writing','International','2027-06-07','Ages 11 to 18, not in college','Free','https://bowseat.org'),
('competition','New York Times Student Editorial Contest','writing','International',null,'Ages 13 to 19. Usually closes April','Free','https://www.nytimes.com/section/learning'),
('competition','Yale Review of International Studies Essay Prize','international relations','International','2027-01-31','High school students, any country','Check entry fee','https://yris.yira.org'),
('competition','USA Computing Olympiad online contests','computer science','International',null,'Usually December to March','Free','https://usaco.org'),
('competition','FIRST Global Challenge - Team Ethiopia','robotics','International',null,'Join through the Team Ethiopia organisers','Ask the organisers','https://first.global/2026-nations/ethiopia-2026/'),
('competition','AOAI Ethiopia National AI Challenge','artificial intelligence','National',null,'Ethiopian students, then selection camp','Check with organisers','https://ioai.ethiofalcon.com/'),
('competition','The Earth Prize 2027','environment','International','2027-01-10','Ages 13 to 19, alone or up to 5','Free','https://www.theearthprize.org'),
('competition','CERN Beamline for Schools','physics','International','2027-03-12','Grades 10 to 12, team experiment proposal','Free','https://beamlineforschools.cern'),
('competition','Conrad Challenge','innovation','International',null,'Ages 13 to 18, teams of 2 to 5 with adult coach','Free to start; 499 USD per team at Innovation Stage','https://www.conradchallenge.org'),
('competition','Breakthrough Junior Challenge','science video','International',null,'Ages 13 to 18. Next round expected about May','Free','https://breakthroughjuniorchallenge.org'),
('competition','NASA Space Apps Challenge','space and technology','International',null,'All ages, minors need consent. Held each October','Free','https://www.spaceappschallenge.org'),
('competition','Wharton Global High School Investment Competition','finance','International',null,'Teams with a teacher. Autumn to spring','Free','https://globalyouth.wharton.upenn.edu'),
('competition','Diamond Challenge','business','International','2027-01-14','High school teams. Confirm rules','Free','https://diamondchallenge.org'),
('competition','picoCTF','cybersecurity','International',null,'Online security puzzles. Check age rule and contest dates','Free','https://picoctf.org'),
('competition','AAPT PhysicsBowl','physics','International',null,'Usually entered through a school. Confirm dates','Check entry fee','https://www.aapt.org'),
('competition','World Historian Student Essay Competition','history','International','2027-03-31','Grades 7 to 12, worldwide','Free','https://www.thewha.org'),
('programs','Yale Young African Scholars 2027','leadership','International','2027-01-20','African students in grade 10 or 11, aged 14 to 18, essays, transcript, recommendation','Free; travel grants by need','https://africanscholars.yale.edu'),
('programs','Yale Young Global Scholars 2027','science','International','2027-01-06','About grade 10 or 11, aged 16 to 18','7,500 USD plus travel; need-based aid','https://globalscholars.yale.edu'),
('programs','INSA Cyber Talent Summer Camp','computer science','National',null,'Age 11 and above. 2027 dates not announced','Check with INSA','https://ctc.insa.gov.et/registration'),
('programs','Canada/USA Mathcamp 2027','maths','International','2027-02-17','Ages 13 to 18, qualifying quiz','7,500 USD in 2026; need-based aid','https://www.mathcamp.org/admission/how_to_apply/'),
('programs','Summer Science Program 2027','science','International','2027-02-17','Ages 16 to 18','11,800 USD in 2026; aid to full need','https://summerscience.org'),
('programs','PROMYS 2027','maths','International',null,'Ages 14 to 18, deadline expected end of February','Up to 8,000 USD; aid case by case','https://promys.org'),
('programs','Ross Mathematics Program','maths','International',null,'Mostly ages 15 to 18, problem set','7,500 USD; some aid','https://rossprogram.org'),
('programs','Stanford SUMaC','maths','International','2027-01-07','Confirm international eligibility and date','About 3,580 USD online; aid by need','https://sumac.spcs.stanford.edu'),
('programs','CS50x (Harvard online course)','computer science','International',null,'Anyone, self-paced. Confirm on official page','Free','https://cs50.harvard.edu/x/'),
('programs','Code in Place (Stanford)','coding','International',null,'Online beginner course. Confirm age rule and dates','Free','https://codeinplace.stanford.edu'),
('programs','Rise for the World','leadership','International',null,'Ages about 15 to 17. Confirm dates','Free','https://www.risefortheworld.org'),
('programs','UWC (United World Colleges)','school programme','International',null,'Ages about 16 to 18, apply through the national committee. Confirm Ethiopia process','Scholarships by need','https://www.uwc.org'),
('programs','African Leadership Academy','leadership','International',null,'Ages about 15 to 19. Confirm dates','Paid; financial aid available','https://www.africanleadershipacademy.org');
commit;

-- ADDS to your table. Run after all_opportunities.sql. Safe to run again: existing titles are skipped.
insert into opportunities (kind,title,subject,scope,deadline,requirements,cost,link)
select v.kind,v.title,v.subject,v.scope,v.deadline::date,v.requirements,v.cost,v.link from (values
('competition','VinUniversity International Entrepreneurship Competition 2027','business','International','2027-02-25','Ages 14 to 18, solo or up to 4, 15-slide pitch deck','Check','https://vinuni.edu.vn'),
('competition','Blue Ocean Student Entrepreneur Competition','business','International','2027-02-21','High school, 5 minute pitch video','Free','https://blueoceancompetition.org'),
('competition','Global Youth Entrepreneurship Challenge','business','International','2027-04-15','Ages 14 to 18, teams of 3 to 8 from one country. Link to confirm','12,000 JPY per team','https://www.google.com/search?q=Global+Youth+Entrepreneurship+Challenge+2027'),
('competition','International History Olympiad 2027','history','International',null,'Qualifier or direct entry. Held in Berlin, 17 to 24 July','Paid plus travel; aid offered','https://www.historyolympiad.com'),
('competition','International Geography Olympiad 2027','geography','International',null,'Ages 16 to 19, national team only. Ethiopia team not confirmed','Check','https://www.geoolympiad.org'),
('competition','YRI Global Essay and Research Proposal Competition','social science','International','2027-01-10','High school students worldwide','Free','https://www.google.com/search?q=YRI+global+essay+research+proposal+competition'),
('competition','Horizon Academic Essay Prize','social science and law','International','2027-01-24','High school. Free registration until 17 January','Free, then 5 USD late fee','https://www.google.com/search?q=Horizon+Academic+Essay+Prize+2027'),
('competition','Harvard International Review Academic Writing Contest','international affairs','International',null,'High school, spring and summer rounds','Check entry fee','https://hir.harvard.edu'),
('competition','Harvard Undergraduate Economics Essay Contest (HIEEC)','economics','International','2027-01-05','Grades 9 to 12, solo, max 1,500 words','Check','https://en.hanlin.com/competition-updates/2892.html'),
('competition','International Economics Olympiad 2027','economics','International',null,'Through a national organiser. Ethiopia organiser not confirmed','Check','https://ecolympiad.org'),
('competition','IEOC Global Economics Challenge (China)','economics','International','2027-01-15','Grades 9 to 12, teams of 4 to 5','Registration fee plus travel','https://en.ieoeconomics.org.cn/news/523.html'),
('competition','World Economics Cup','economics','International',null,'Grades 9 to 12, online rounds, through a school','Low or free','https://www.worldeconcup.org'),
('competition','Canadian Computing Competition','computer science','International','2027-02-11','Grades 9 to 12, needs a registered school','Small school fee','https://cemc.uwaterloo.ca'),
('competition','GENIUS Olympiad','environment, art and writing','International',null,'Grades 8 to 12, project entry. Usually about March','Application fee; finals in the US','https://geniusolympiad.org'),
('competition','iGEM High School Track','synthetic biology','International',null,'School or lab team, spring registration','Team fee','https://igem.org'),
('competition','International Mathematical Olympiad 2027','maths','International',null,'Under 20, national team only. Ask how Ethiopia selects','Free','https://www.imo-official.org'),
('competition','International Olympiad in Informatics 2027','computer science','International',null,'Under 20, national team only. Ask how Ethiopia selects','Free','https://ioinformatics.org'),
('competition','Robofest Ethiopia 2027','robotics','National',null,'Grades 9 to 12, autonomous robots, with Abugida Robotics','Check','https://noviq.et/discover/robofest-ethiopia-2027-national-robotics-stem-6b098111dd8973d558dbf433'),
('competition','Ethio Robotics Tournaments','robotics','National',null,'VEX robotics, Addis Ababa','Check','https://ethiorobotics.et/competitions/'),
('competition','Ethiopian Spelling Bee 2026/2027','english','National',null,'Regional rounds. Ask the organisers about your age group','Check','https://www.facebook.com/100087882507724/'),
('research','Cambridge Centre for International Research seminars','social science and business','International',null,'Grades 11 and 12, 13 weeks online','Paid; ask about aid','https://www.cambridge-research.org'),
('research','Hinksey Labs Research Scholars','business','International',null,'12 weeks online, winter and summer','Check fee','https://www.google.com/search?q=Hinksey+Labs+Research+Scholars'),
('research','Pioneer Academics','any subject','International',null,'Online research paper with a professor','Paid; need-based aid','https://pioneeracademics.com'),
('programs','AddisCoder 2027','computer science','National','2026-12-31','Ethiopian students in grades 9 to 11, transcripts. No coding experience needed','Free, with dormitory and meals','https://www.addiscoder.com'),
('programs','EAII AI Summer Camp','artificial intelligence','National',null,'Intake usually opens mid-year, Addis Ababa','Check','https://aii.et/summercamp'),
('programs','STEMpower university summer programmes','science and electronics','National',null,'Grades 9 to 12, regional university STEM centres','Check','https://www.google.com/search?q=STEMpower+Ethiopia+university+summer+program'),
('programs','St. John Baptist De La Salle Summer Academy','STEM and English','National',null,'July and August, Addis Ababa','Check','https://www.stjohn.edu.et/summer-programs'),
('internship','Institution of the Patron remote internship','arts and heritage','International','2027-02-28','12 weeks, letter of intent. Confirm high school students are accepted','Unpaid','https://institutionofthepatron.com/internships'),
('internship','StandOut Connect internship','careers','International','2027-01-04','Matching programme. Confirm remote places for Ethiopia','Check fee before applying','https://www.standoutconnect.org'),
('internship','Ethiopian Red Cross youth volunteering','community and first aid','National',null,'Volunteering. Ask your local branch about the age rule','Ask the branch','https://redcrosseth.org'),
('internship','YWCA Ethiopia volunteering','community and tutoring','National',null,'Volunteering. Confirm the programme still runs','Ask YWCA','https://www.google.com/search?q=YWCA+Ethiopia+volunteer'),
('internship','Addis Ababa youth centres volunteering','community','National',null,'Volunteering such as tutoring and clubs. Visit a nearby centre','Ask the centre','https://www.unesco.org/creativity/en/policy-monitoring-platform/addis-ababa-city-administration-youth-centers')
) as v(kind,title,subject,scope,deadline,requirements,cost,link)
where not exists (select 1 from opportunities o where o.title = v.title);

insert into opportunities (kind,title,subject,scope,deadline,requirements,cost,link)
select v.kind,v.title,v.subject,v.scope,v.deadline::date,v.requirements,v.cost,v.link from (values
('competition','Immerse Education Essay Competition','any subject','International','2026-10-25','Ages 13 to 18, about 500 words','Free; prizes are full or partial scholarships','https://www.immerse.education/essay-competition/'),
('competition','Write the World competitions','writing','International',null,'Teen writers, new competitions through the year. Check age rules','Free','https://writetheworld.org'),
('competition','Harvard Crimson Global Essay Competition','writing','International','2027-02-10','High school students worldwide. Registration date; essays due later','Paid entry fee','https://www.essaycomp.org'),
('competition','Cambridge Re:think Essay Competition','any subject','International',null,'Ages 11 to 18, up to 2,000 words','Free','https://www.google.com/search?q=Cambridge+Re%3Athink+Essay+Competition'),
('competition','Bennington Young Writers Awards','creative writing','International','2026-11-01','Grades 9 to 12, US and international. Poetry, fiction, nonfiction','Free','https://www.bennington.edu/events/young-writers-awards'),
('competition','Ayn Rand Institute Essay Contests','literature','International',null,'Ages 13 and above, worldwide. Essay on a set novel','Free','https://aynrand.org/students/essay-contests/'),
('competition','Kemper Human Rights Essay Contest','human rights','International','2026-12-10','Confirm that students in Ethiopia can enter','Check','https://www.google.com/search?q=Kemper+Human+Rights+Essay+Contest'),
('competition','Royal Institute of Philosophy Think Essay Prize','philosophy','International','2027-04-19','Confirm the age rule','Check','https://royalinstitutephilosophy.org'),
('competition','Marshall Society Essay Competition (Cambridge)','economics','International',null,'School students. Check the yearly call','Free','https://www.google.com/search?q=Marshall+Society+Essay+Competition'),
('competition','LSE Students Union Economics Society Essay Competition','economics','International',null,'High school students; check yearly rules','Free','https://www.google.com/search?q=LSESU+Economics+Society+Essay+Competition'),
('competition','River of Words poetry and art contest','poetry and art','International',null,'Young people; check age and date','Free','https://www.google.com/search?q=River+of+Words+contest')
) as v(kind,title,subject,scope,deadline,requirements,cost,link)
where not exists (select 1 from opportunities o where o.title = v.title);

-- Run AFTER all_opportunities.sql and more_opportunities.sql. Safe to run again.
alter table opportunities add column if not exists next_estimate text;

-- RSI: the 2027 round has closed, but it is useful for next year.
insert into opportunities (kind, title, subject, scope, deadline, requirements, cost, link)
select 'research', 'Research Science Institute (RSI)', 'science', 'International', date '2026-12-11',
       'About grade 11. Check whether Ethiopian students can apply', 'Application fee can be waived; check programme costs',
       'https://www.cee.org/programs/research-science-institute'
where not exists (select 1 from opportunities where title = 'Research Science Institute (RSI)');

-- Estimates based on the last known round. They are not official dates.
update opportunities o set next_estimate = v.note
from (values
  ('John Locke Global Essay Prize', 'Estimate: register about 31 March 2027, essay about 31 May 2027'),
  ('New York Times Student Editorial Contest', 'Estimate: April 2027'),
  ('Ross Mathematics Program', 'Estimate: early March 2027'),
  ('PROMYS 2027', 'Estimate: end of February 2027'),
  ('INSA Cyber Talent Summer Camp', 'Estimate: registration about May 2027'),
  ('NYAS Junior Academy', 'General applications expected April 2027'),
  ('GENIUS Olympiad', 'Estimate: about March 2027'),
  ('Breakthrough Junior Challenge', '2026 deadline passed. Estimate: September 2027'),
  ('NASA Space Apps Challenge', '2026 event passed. Estimate: October 2027'),
  ('Wharton Global High School Investment Competition', '2026 sign-up passed. Estimate: September 2027')
) as v(title, note)
where o.title = v.title;

-- The website will read this list. The label updates itself every day.
create or replace view opportunity_list with (security_invoker = true) as
select o.*,
  case when deadline < current_date then 'Deadline passed'
       when deadline is null then 'Date not confirmed'
       else 'Deadline: ' || to_char(deadline, 'FMDD Month YYYY') end as status,
  case when deadline < current_date
       then 'Estimate for next round: ' || to_char(deadline + interval '1 year', 'FMMonth YYYY')
       else next_estimate end as next_round
from opportunities o;


update opportunities set next_estimate = 'Estimate: about May 2027' where title = 'Cambridge Re:think Essay Competition';
update opportunities set next_estimate = 'Estimate: about September 2027' where title = 'LSE Students Union Economics Society Essay Competition';

-- Let the website read and, after log in, write.
grant usage on schema public to anon, authenticated;
grant select on opportunities, opportunity_list, posts, likes, comments to anon, authenticated;
grant insert on posts, likes, comments to authenticated;
grant delete on likes to authenticated;

select kind, count(*) from opportunities group by kind order by kind;
