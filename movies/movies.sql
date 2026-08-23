DO $$

declare v_movie_dvd int;
declare v_movie_bluray int;


declare v_movie int;
declare v_tv_season int;

declare v_disney int;
declare v_warner int;
declare v_20th int;
declare v_marvel int;
declare v_mgm int;
declare v_lionsgate int;
declare v_universal int;
declare v_summit int;
declare v_columbia int;
declare v_dreamworks int;
declare v_classic int;
declare v_touchstone int;
declare v_Paramount int;
declare v_Pixar int;
declare v_tri_star int;
declare v_HBO int;
declare v_Anchor int;
declare v_ABC int;
declare v_Shout int;
declare v_Bravo int;
declare v_Showtime int;

begin
--movie types
if exists (select id from library_movietype where movie_type = 'DVD') Then
    select id into v_movie_dvd from library_movietype where movie_type = 'DVD';
else
    insert into library_movietype (movie_type) values ('DVD') returning id into v_movie_dvd;
end if;

if exists (select id from library_movietype where movie_type = 'Blu-Ray') Then
    select id into v_movie_bluray from library_movietype where movie_type = 'Blu-Ray';
else
    insert into library_movietype (movie_type) values ('Blu-Ray') returning id into v_movie_bluray;
end if;

--movie formats
if exists (select id from library_movieformat where movie_format = 'Movie') Then
    select id into v_movie from library_movieformat where movie_format = 'Movie';
else
    insert into library_movieformat (movie_format) values ('Movie') returning id into v_movie;
end if;

if exists (select id from library_movieformat where movie_format = 'TV Season') Then
    select id into v_tv_season from library_movieformat where movie_format = 'TV Season';
else
    insert into library_movieformat (movie_format) values ('TV Season') returning id into v_tv_season;
end if;

--library_movieproductioncompany movie_producer
--declare v_disney int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Disney') Then
    select id into v_disney from library_movieproductioncompany where movie_producer = 'Disney';
else
    insert into library_movieproductioncompany (movie_producer) values ('Disney') returning id into v_disney;
end if;
--declare v_warner int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Warner Brothers') Then
    select id into v_warner from library_movieproductioncompany where movie_producer = 'Warner Brothers';
else
    insert into library_movieproductioncompany (movie_producer) values ('Warner Brothers') returning id into v_warner;
end if;
--declare v_20th int;
if exists (select id from library_movieproductioncompany where movie_producer = '20th Century Fox') Then
    select id into v_20th from library_movieproductioncompany where movie_producer = '20th Century Fox';
else
    insert into library_movieproductioncompany (movie_producer) values ('20th Century Fox') returning id into v_20th;
end if;
--declare v_marvel int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Marvel Studios') Then
    select id into v_marvel from library_movieproductioncompany where movie_producer = 'Marvel Studios';
else
    insert into library_movieproductioncompany (movie_producer) values ('Marvel Studios') returning id into v_marvel;
end if;
--declare v_mgm int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Mgm') Then
    select id into v_mgm from library_movieproductioncompany where movie_producer = 'Mgm';
else
    insert into library_movieproductioncompany (movie_producer) values ('Mgm') returning id into v_mgm;
end if;
--declare v_lionsgate int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Lionsgate') Then
    select id into v_lionsgate from library_movieproductioncompany where movie_producer = 'Lionsgate';
else
    insert into library_movieproductioncompany (movie_producer) values ('Lionsgate') returning id into v_lionsgate;
end if;
--declare v_universal int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Universal') Then
    select id into v_universal from library_movieproductioncompany where movie_producer = 'Universal';
else
    insert into library_movieproductioncompany (movie_producer) values ('Universal') returning id into v_universal;
end if;
--declare v_summit int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Summit Entertainment') Then
    select id into v_summit from library_movieproductioncompany where movie_producer = 'Summit Entertainment';
else
    insert into library_movieproductioncompany (movie_producer) values ('Summit Entertainment') returning id into v_summit;
end if;
--declare v_columbia int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Columbia Pictures') Then
    select id into v_columbia from library_movieproductioncompany where movie_producer = 'Columbia Pictures';
else
    insert into library_movieproductioncompany (movie_producer) values ('Columbia Pictures') returning id into v_columbia;
end if;
--declare v_dreamworks int;
if exists (select id from library_movieproductioncompany where movie_producer = 'DreamWorks') Then
    select id into v_dreamworks from library_movieproductioncompany where movie_producer = 'DreamWorks';
else
    insert into library_movieproductioncompany (movie_producer) values ('DreamWorks') returning id into v_dreamworks;
end if;
--declare v_classic int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Classic Media') Then
    select id into v_classic from library_movieproductioncompany where movie_producer = 'Classic Media';
else
    insert into library_movieproductioncompany (movie_producer) values ('Classic Media') returning id into v_classic;
end if;
--declare v_touchstone int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Touchstone') Then
    select id into v_touchstone from library_movieproductioncompany where movie_producer = 'Touchstone';
else
    insert into library_movieproductioncompany (movie_producer) values ('Touchstone') returning id into v_touchstone;
end if;
--declare v_Paramount int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Paramount') Then
    select id into v_Paramount from library_movieproductioncompany where movie_producer = 'Paramount';
else
    insert into library_movieproductioncompany (movie_producer) values ('Paramount') returning id into v_Paramount;
end if;
--declare v_Pixar int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Pixar') Then
    select id into v_Pixar from library_movieproductioncompany where movie_producer = 'Pixar';
else
    insert into library_movieproductioncompany (movie_producer) values ('Pixar') returning id into v_Pixar;
end if;
--declare v_tri_star int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Tri Star') Then
    select id into v_tri_star from library_movieproductioncompany where movie_producer = 'Tri Star';
else
    insert into library_movieproductioncompany (movie_producer) values ('Tri Star') returning id into v_tri_star;
end if;
--declare v_HBO int;
if exists (select id from library_movieproductioncompany where movie_producer = 'HBO') Then
    select id into v_HBO from library_movieproductioncompany where movie_producer = 'HBO';
else
    insert into library_movieproductioncompany (movie_producer) values ('HBO') returning id into v_HBO;
end if;
--declare v_Anchor int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Anchor Bay') Then
    select id into v_Anchor from library_movieproductioncompany where movie_producer = 'Anchor Bay';
else
    insert into library_movieproductioncompany (movie_producer) values ('Anchor Bay') returning id into v_Anchor;
end if;
--declare v_ABC int;
if exists (select id from library_movieproductioncompany where movie_producer = 'ABC') Then
    select id into v_ABC from library_movieproductioncompany where movie_producer = 'ABC';
else
    insert into library_movieproductioncompany (movie_producer) values ('ABC') returning id into v_ABC;
end if;
--declare v_Shout int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Shout Factory') Then
    select id into v_Shout from library_movieproductioncompany where movie_producer = 'Shout Factory';
else
    insert into library_movieproductioncompany (movie_producer) values ('Shout Factory') returning id into v_Shout;
end if;
--declare v_Bravo int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Bravo') Then
    select id into v_Bravo from library_movieproductioncompany where movie_producer = 'Bravo';
else
    insert into library_movieproductioncompany (movie_producer) values ('Bravo') returning id into v_Bravo;
end if;
--declare v_Showtime int;
if exists (select id from library_movieproductioncompany where movie_producer = 'Showtime') Then
    select id into v_Showtime from library_movieproductioncompany where movie_producer = 'Showtime';
else
    insert into library_movieproductioncompany (movie_producer) values ('Showtime') returning id into v_Showtime;
end if;


Insert into library_movie (title, movie_type_id, movie_format_id, production_company_id)
values
('101 Dalmatians',v_movie_bluray,v_movie,v_disney)
,('21',v_movie_dvd,v_movie,NULL)
,('300',v_movie_dvd,v_movie,NULL)
,('2 Fast 2 Furious',v_movie_dvd,v_movie,NULL)
,('27 Dresses',v_movie_dvd,v_movie,NULL)
,('40-Year Old Virgin',v_movie_dvd,v_movie,NULL)
,('A Christmas Story',v_movie_dvd,v_movie,v_warner)
,('A Goofy Movie',v_movie_dvd,v_movie,v_disney)
,('Adams Family',v_movie_dvd,v_movie,NULL)
,('Adams Family Values',v_movie_dvd,v_movie,NULL)
,('Adventures in Babysitting',v_movie_dvd,v_movie,v_touchstone)
,('Aladdin',v_movie_bluray,v_movie,NULL)
,('Alice in Wonderland',v_movie_bluray,v_movie,NULL)
,('Alien',v_movie_dvd,v_movie,v_20th)
,('Alien 3',v_movie_dvd,v_movie,v_20th)
,('Alien Covenant',v_movie_bluray,v_movie,v_20th)
,('Alien Resurrection',v_movie_dvd,v_movie,v_20th)
,('Alien Versus Predator  ',v_movie_dvd,v_movie,v_20th)
,('Alien Versus Predator Requiem',v_movie_dvd,v_movie,v_20th)
,('Aliens',v_movie_dvd,v_movie,v_20th)
,('Anastasia',v_movie_dvd,v_movie,v_20th)
,('Anchorman',v_movie_dvd,v_movie,NULL)
,('Aquaman',v_movie_bluray,v_movie,v_warner)
,('Aquamarine',v_movie_dvd,v_movie,v_20th)
,('Austin Powers Goldmember',v_movie_dvd,v_movie,NULL)
,('Austin Powers International Man of Mysters',v_movie_dvd,v_movie,NULL)
,('Austin Powers The Spy Who Shagged Me',v_movie_dvd,v_movie,NULL)
,('Avatar',v_movie_bluray,v_movie,v_20th)
,('Avengers Age of Ultron',v_movie_bluray,v_movie,v_marvel)
,('Avengers Infinity War',v_movie_bluray,v_movie,v_marvel)
,('Baby Geniuses',v_movie_dvd,v_movie,NULL)
,('Bambi',v_movie_bluray,v_movie,v_disney)
,('Batman',v_movie_dvd,v_movie,v_warner)
,('Batman and Robin',v_movie_dvd,v_movie,v_warner)
,('Batman Begins',v_movie_dvd,v_movie,v_warner)
,('Batman Forever',v_movie_dvd,v_movie,v_warner)
,('Batman Returns',v_movie_dvd,v_movie,v_warner)
,('Batman The Dark Knight',v_movie_dvd,v_movie,v_warner)
,('Batman V. Superman Dawn of Justice',v_movie_bluray,v_movie,v_warner)
,('Beauty and the Beast',v_movie_bluray,v_movie,NULL)
,('Beauty and the Beast (Animation)',v_movie_bluray,v_movie,NULL)
,('Because I Said So',v_movie_dvd,v_movie,NULL)
,('Bedazzled',v_movie_dvd,v_movie,v_20th)
,('Bedknobs and Broomsticks',v_movie_dvd,v_movie,v_disney)
,('Beetlejuice',v_movie_dvd,v_movie,v_warner)
,('Ben-hur',v_movie_bluray,v_movie,v_mgm)
,('Bewitched',v_movie_dvd,v_movie,NULL)
,('Big Hero Six',v_movie_bluray,v_movie,v_disney)
,('Big Momma''s House',v_movie_dvd,v_movie,v_20th)
,('Black Panther',v_movie_bluray,v_movie,v_marvel)
,('Black Sails season one',v_movie_dvd,v_tv_season,v_Anchor)
,('Black Sails season three',v_movie_bluray,v_tv_season,v_Anchor)
,('Black Sails season two',v_movie_bluray,v_tv_season,v_Anchor)
,('Black Swan',v_movie_bluray,v_movie,v_20th)
,('Blast From the Past',v_movie_dvd,v_movie,NULL)
,('Bohemian Rhapsody',v_movie_dvd,v_movie,v_20th)
,('Book Club',v_movie_dvd,v_movie,v_Paramount)
,('Bridesmaids',v_movie_dvd,v_movie,NULL)
,('Bring It On',v_movie_dvd,v_movie,v_universal)
,('Brother Bear',v_movie_dvd,v_movie,v_disney)
,('Brother Bear 2',v_movie_dvd,v_movie,v_disney)
,('Buffy The Vampire Slayer',v_movie_dvd,v_movie,v_20th)
,('Calendar Girls',v_movie_dvd,v_movie,NULL)
,('Can''t Buy Me Love',v_movie_dvd,v_movie,v_touchstone)
,('Catch Me If You Can',v_movie_dvd,v_movie,NULL)
,('Chaos Walking',v_movie_bluray,v_movie,v_lionsgate)
,('Charlie''s Angels',v_movie_dvd,v_movie,NULL)
,('Cheaper By the Dozen',v_movie_dvd,v_movie,NULL)
,('Chicago',v_movie_dvd,v_movie,NULL)
,('Chitty Chitty Bang Bang',v_movie_dvd,v_movie,v_mgm)
,('Christmas Vacation',v_movie_dvd,v_movie,v_warner)
,('Christmas with the Kranks',v_movie_dvd,v_movie,v_columbia)
,('Christopher Robin',v_movie_bluray,v_movie,v_disney)
,('Cinderella',v_movie_dvd,v_movie,v_disney)
,('Clash of the Titans',v_movie_dvd,v_movie,NULL)
,('Clockstoppers',v_movie_dvd,v_movie,NULL)
,('Clue',v_movie_dvd,v_movie,NULL)
,('Clueless',v_movie_dvd,v_movie,NULL)
,('Coneheads',v_movie_dvd,v_movie,v_Paramount)
,('Congo',v_movie_dvd,v_movie,NULL)
,('Corpse Bride',v_movie_dvd,v_movie,v_warner)
,('Coyote Ugly',v_movie_dvd,v_movie,NULL)
,('Dare Devil',v_movie_dvd,v_movie,NULL)
,('Desperate Housewives the complete series',v_movie_dvd,v_tv_season,v_ABC)
,('Despicable Me',v_movie_dvd,v_movie,v_universal)
,('Despicable Me 2',v_movie_dvd,v_movie,v_universal)
,('Detective Pikachu',v_movie_bluray,v_movie,v_warner)
,('Diary of a Mad Black Woman',v_movie_dvd,v_movie,NULL)
,('Dirty Dancing',v_movie_dvd,v_movie,NULL)
,('Dirty Dancing Havana Nights',v_movie_dvd,v_movie,NULL)
,('Doctor Strange',v_movie_bluray,v_movie,NULL)
,('Down with Love',v_movie_dvd,v_movie,NULL)
,('Dr. Sleep',v_movie_bluray,v_movie,v_warner)
,('Dune Part Two',v_movie_bluray,v_movie,v_warner)
,('Enough',v_movie_dvd,v_movie,NULL)
,('Epic Movie',v_movie_dvd,v_movie,v_20th)
,('Eragon',v_movie_dvd,v_movie,v_20th)
,('Erin Brockovich',v_movie_dvd,v_movie,NULL)
,('European Vacation',v_movie_dvd,v_movie,NULL)
,('Ever After a Cinderella Story',v_movie_dvd,v_movie,NULL)
,('Evolution',v_movie_dvd,v_movie,v_dreamworks)
,('Fantasia',v_movie_dvd,v_movie,v_disney)
,('Fantasia 2000',v_movie_dvd,v_movie,v_disney)
,('Fantastic 4  ',v_movie_dvd,v_movie,v_20th)
,('Fantastic 4 Rise of the Silver Surfer',v_movie_dvd,v_movie,v_20th)
,('Fantastic Beasts and Where to Find Them',v_movie_bluray,v_movie,v_warner)
,('Fantastic Beasts the Crimes of Grindelwald',v_movie_bluray,v_movie,v_warner)
,('Fern Gully The Last Rainforest',v_movie_dvd,v_movie,v_20th)
,('Finding Dory',v_movie_bluray,v_movie,v_disney)
,('Finding Nemo',v_movie_bluray,v_movie,v_disney)
,('Fool''s Gold',v_movie_dvd,v_movie,v_warner)
,('Footloose',v_movie_dvd,v_movie,NULL)
,('Fools Rush In',v_movie_dvd,v_movie,v_columbia)
,('Frozen',v_movie_dvd,v_movie,v_disney)
,('Frozen two',v_movie_dvd,v_movie,v_disney)
,('Game of Thrones season eight',v_movie_bluray,v_tv_season,v_HBO)
,('Game of Thrones season five',v_movie_bluray,v_tv_season,v_HBO)
,('Game of Thrones season four',v_movie_dvd,v_tv_season,v_HBO)
,('Game of Thrones season one',v_movie_dvd,v_tv_season,v_HBO)
,('Game of Thrones season seven',v_movie_bluray,v_tv_season,v_HBO)
,('Game of Thrones season six',v_movie_bluray,v_tv_season,v_HBO)
,('Game of Thrones season three',v_movie_bluray,v_tv_season,v_HBO)
,('Game of Thrones season two',v_movie_dvd,v_tv_season,v_HBO)
,('Gatsby',v_movie_dvd,v_movie,NULL)
,('Ghost Ship',v_movie_dvd,v_movie,v_warner)
,('Ghostbusters 1',v_movie_dvd,v_movie,v_columbia)
,('Ghostbusters 2',v_movie_dvd,v_movie,v_columbia)
,('Gone Girl',v_movie_dvd,v_movie,NULL)
,('Good Will Hunting',v_movie_dvd,v_movie,NULL)
,('Gran Torino',v_movie_dvd,v_movie,NULL)
,('Grease',v_movie_dvd,v_movie,NULL)
,('Grown Ups',v_movie_dvd,v_movie,NULL)
,('Grumpier Old Men',v_movie_dvd,v_movie,NULL)
,('Guardians of the Galaxy',v_movie_bluray,v_movie,v_marvel)
,('Guardians of the Galaxy Vol. 2',v_movie_bluray,v_movie,NULL)
,('Hairspray',v_movie_dvd,v_movie,NULL)
,('Hall Pass',v_movie_dvd,v_movie,NULL)
,('Hansel and Gretel Witch Hunters',v_movie_bluray,v_movie,NULL)
,('Happy Feet',v_movie_dvd,v_movie,v_warner)
,('Harry Potter 20th anniversary return to Hogwarts',v_movie_dvd,v_movie,v_warner)
,('Harry Potter and the Chamber of Secrets (2)',v_movie_dvd,v_movie,v_warner)
,('Harry Potter and the Deathly Hallows Part 1 (7)',v_movie_dvd,v_movie,v_warner)
,('Harry Potter and the Deathly Hallows Part 2 (8)',v_movie_dvd,v_movie,v_warner)
,('Harry Potter and the Goblet of Fire (4)',v_movie_dvd,v_movie,v_warner)
,('Harry Potter and the Half-Blood Prince (6)',v_movie_dvd,v_movie,v_warner)
,('Harry Potter and the Order of the Phoenix (5)',v_movie_dvd,v_movie,v_warner)
,('Harry Potter and the Prisoner of Azkaban (3)',v_movie_dvd,v_movie,v_warner)
,('Harry Potter and the Sorcer''s Stone (1)',v_movie_dvd,v_movie,v_warner)
,('Haunting',v_movie_dvd,v_movie,NULL)
,('Head Over Heels',v_movie_dvd,v_movie,NULL)
,('Hidden Figures',v_movie_bluray,v_movie,v_20th)
,('Hocus Pocus',v_movie_bluray,v_movie,v_disney)
,('Home Alone',v_movie_dvd,v_movie,v_20th)
,('Hot Rod',v_movie_dvd,v_movie,NULL)
,('Hotel Transylvania three',v_movie_dvd,v_movie,v_columbia)
,('House of Wax',v_movie_dvd,v_movie,v_warner)
,('How I Met Your Mother Season 1',v_movie_dvd,v_tv_season,NULL)
,('How I Met Your Mother Season 3',v_movie_dvd,v_tv_season,NULL)
,('How I Met Your Mother Season 4',v_movie_dvd,v_tv_season,NULL)
,('How the Grinch stole Christmas',v_movie_bluray,v_movie,v_universal)
,('How to Train Your Dragon',v_movie_bluray,v_movie,v_dreamworks)
,('How to Train Your Dragon two',v_movie_bluray,v_movie,v_dreamworks)
,('I am legend',v_movie_dvd,v_movie,v_warner)
,('I Love You, Man',v_movie_dvd,v_movie,v_Paramount)
,('I Now Pronounce You Chuck and Larry',v_movie_dvd,v_movie,NULL)
,('I, Tanya',v_movie_dvd,v_movie,v_universal)
,('Ice Age',v_movie_dvd,v_movie,NULL)
,('In Good Company',v_movie_dvd,v_movie,NULL)
,('In Her Shoes',v_movie_dvd,v_movie,NULL)
,('Indiana Jones and the Kingdom of the Crystal Skull',v_movie_dvd,v_movie,v_Paramount)
,('Indiana Jones and the Last Crusade',v_movie_dvd,v_movie,NULL)
,('Indiana Jones and the Raiders of the Lost Ark',v_movie_dvd,v_movie,NULL)
,('Indiana Jones and the Temple of Doom',v_movie_dvd,v_movie,NULL)
,('Inside Out',v_movie_dvd,v_movie,v_disney)
,('Iron Man',v_movie_dvd,v_movie,v_Paramount)
,('Iron Man 2',v_movie_dvd,v_movie,v_Paramount)
,('Jackfrost',v_movie_dvd,v_movie,v_warner)
,('James Bond 007 Casino Royale',v_movie_dvd,v_movie,NULL)
,('James Bond Skyfall',v_movie_dvd,v_movie,NULL)
,('Jingle all the Way',v_movie_dvd,v_movie,v_20th)
,('Joe Somebody',v_movie_dvd,v_movie,v_20th)
,('Journey to the Center of the Earth',v_movie_dvd,v_movie,NULL)
,('Jurassic Park',v_movie_dvd,v_movie,v_universal)
,('Jurassic Park III',v_movie_dvd,v_movie,NULL)
,('Jurassic World',v_movie_dvd,v_movie,NULL)
,('Jurassic World Fallen Kingdom',v_movie_bluray,v_movie,v_universal)
,('Just Friends',v_movie_dvd,v_movie,NULL)
,('Just Married',v_movie_dvd,v_movie,v_20th)
,('Justice League',v_movie_bluray,v_movie,v_warner)
,('King Arthur',v_movie_bluray,v_movie,v_warner)
,('Knocked Up',v_movie_dvd,v_movie,NULL)
,('Kronk''s New Groove',v_movie_bluray,v_movie,v_disney)
,('La La Land',v_movie_bluray,v_movie,v_summit)
,('Lady and the Tramp',v_movie_dvd,v_movie,v_disney)
,('Lady and the Tramp II',v_movie_dvd,v_movie,v_disney)
,('Lights Out',v_movie_dvd,v_movie,v_warner)
,('Limitless',v_movie_dvd,v_movie,NULL)
,('Little Fockers',v_movie_dvd,v_movie,NULL)
,('Mad Max Fury Road',v_movie_dvd,v_movie,NULL)
,('Madagasgar Escape 2 Africa',v_movie_dvd,v_movie,v_dreamworks)
,('Marie Antoinette',v_movie_dvd,v_movie,NULL)
,('Marley and Me',v_movie_dvd,v_movie,NULL)
,('Mary Poppins',v_movie_bluray,v_movie,v_disney)
,('Material Girls',v_movie_dvd,v_movie,NULL)
,('Matrix',v_movie_dvd,v_movie,NULL)
,('Matrix Reloaded',v_movie_dvd,v_movie,NULL)
,('Matrix Revolutions',v_movie_dvd,v_movie,NULL)
,('Maze Runner the Death Cure',v_movie_bluray,v_movie,v_20th)
,('Mean Girls',v_movie_dvd,v_movie,NULL)
,('Meet the Fockers',v_movie_dvd,v_movie,NULL)
,('Memoirs of a Geisha',v_movie_dvd,v_movie,NULL)
,('Men in Black',v_movie_dvd,v_movie,v_columbia)
,('Men in Black 2',v_movie_dvd,v_movie,v_columbia)
,('Men in Black 3',v_movie_dvd,v_movie,v_columbia)
,('Minions',v_movie_bluray,v_movie,v_universal)
,('Miss Congeniality',v_movie_dvd,v_movie,NULL)
,('Moana',v_movie_dvd,v_movie,v_disney)
,('Mona Lisa Smile',v_movie_dvd,v_movie,NULL)
,('Monster House',v_movie_dvd,v_movie,v_columbia)
,('Monsters Inc.',v_movie_dvd,v_movie,v_Pixar)
,('Mortal Engines',v_movie_dvd,v_movie,v_universal)
,('Mortal Kombat',v_movie_dvd,v_movie,v_warner)
,('Mortal Kombat Annihilation',v_movie_dvd,v_movie,v_warner)
,('Mortal Kombat Legacy',v_movie_dvd,v_movie,v_warner)
,('Moulin Rouge',v_movie_dvd,v_movie,NULL)
,('Mr. Magorium''s Wonder Emporium',v_movie_dvd,v_movie,v_20th)
,('Mrs. Doubtfire',v_movie_dvd,v_movie,NULL)
,('Mulan',v_movie_dvd,v_movie,v_disney)
,('Mulan (Animation)',v_movie_dvd,v_movie,v_disney)
,('My Big Fat Greek Wedding',v_movie_dvd,v_movie,NULL)
,('My Cousin Vinny',v_movie_dvd,v_movie,v_20th)
,('My Super Ex-Girlfriend',v_movie_dvd,v_movie,NULL)
,('Narnia Prince Caspian',v_movie_dvd,v_movie,v_disney)
,('Narnia The Lion, The Witch and the Wardrobe ',v_movie_dvd,v_movie,v_disney)
,('Narnia The Voyage of the Dawn Trader',v_movie_dvd,v_movie,v_20th)
,('National Treasure',v_movie_dvd,v_movie,NULL)
,('Never Been Kissed',v_movie_dvd,v_movie,NULL)
,('Night at the Museum',v_movie_dvd,v_movie,NULL)
,('Now and Then',v_movie_dvd,v_movie,NULL)
,('OC the complete series',v_movie_dvd,v_tv_season,v_warner)
,('Ocean''s 12',v_movie_dvd,v_movie,v_warner)
,('Ocean''s 13',v_movie_bluray,v_movie,v_warner)
,('Ocean''s Eleven',v_movie_dvd,v_movie,v_warner)
,('Out to Sea',v_movie_dvd,v_movie,NULL)
,('Paranormal Activity  ',v_movie_dvd,v_movie,v_Paramount)
,('Paranormal Activity 2',v_movie_dvd,v_movie,v_Paramount)
,('Passengers',v_movie_dvd,v_movie,v_columbia)
,('Patch Adams',v_movie_dvd,v_movie,v_universal)
,('Peter pan',v_movie_bluray,v_movie,v_disney)
,('Phat Girlz',v_movie_dvd,v_movie,NULL)
,('Pirates of the Caribbean At World''s End',v_movie_dvd,v_movie,NULL)
,('Pirates of the Caribbean Dead Man''s Chest',v_movie_dvd,v_movie,NULL)
,('Pirates of the Caribbean The Curse of the Black Pearl',v_movie_dvd,v_movie,NULL)
,('Planet 51',v_movie_dvd,v_movie,v_tri_star)
,('Pocahantas',v_movie_bluray,v_movie,NULL)
,('Pocahantas II',v_movie_bluray,v_movie,NULL)
,('Poltergeist',v_movie_dvd,v_movie,v_warner)
,('Predator',v_movie_dvd,v_movie,v_20th)
,('Predator 2',v_movie_dvd,v_movie,v_20th)
,('Pretty Woman',v_movie_dvd,v_movie,NULL)
,('Pride and Prejudice',v_movie_dvd,v_movie,NULL)
,('Princess Diaries 2',v_movie_dvd,v_movie,v_disney)
,('Prometheus',v_movie_dvd,v_movie,v_20th)
,('Ready Player One',v_movie_bluray,v_movie,v_warner)
,('Red',v_movie_dvd,v_movie,v_summit)
,('Red Eye',v_movie_dvd,v_movie,NULL)
,('Resident Evil: Afterlife',v_movie_dvd,v_movie,NULL)
,('Rio',v_movie_dvd,v_movie,v_20th)
,('Robin Hood',v_movie_dvd,v_movie,v_disney)
,('Role Models',v_movie_dvd,v_movie,NULL)
,('Rumor Has it',v_movie_dvd,v_movie,NULL)
,('Rush Hour 2',v_movie_dvd,v_movie,NULL)
,('RV',v_movie_dvd,v_movie,NULL)
,('Santa Claus is Comin'' to Town!',v_movie_dvd,v_movie,NULL)
,('Scary Movie',v_movie_dvd,v_movie,NULL)
,('Sex and the City',v_movie_dvd,v_movie,NULL)
,('Sex and the City 2',v_movie_dvd,v_movie,NULL)
,('Sex and the City season one',v_movie_dvd,v_tv_season,v_HBO)
,('Sex and the City season two',v_movie_dvd,v_tv_season,v_HBO)
,('Sex and the City season five',v_movie_dvd,v_tv_season,v_HBO)
,('Sex and the City season six part one',v_movie_dvd,v_tv_season,v_HBO)
,('Shang Chi and the Legend of the 10 Rings',v_movie_dvd,v_movie,v_marvel)
,('Sherlock Holmes',v_movie_bluray,v_movie,v_warner)
,('Sherlock Holmes A Game of Shadows',v_movie_dvd,v_movie,NULL)
,('Shrek',v_movie_dvd,v_movie,v_dreamworks)
,('Shutter Island',v_movie_dvd,v_movie,v_Paramount)
,('Six Days, Seven Nights',v_movie_dvd,v_movie,v_touchstone)
,('Sleeping Beauty Special Edition',v_movie_dvd,v_movie,v_disney)
,('Sleepy Hollow',v_movie_dvd,v_movie,NULL)
,('Snitch',v_movie_dvd,v_movie,NULL)
,('Snow White and the Huntsman',v_movie_bluray,v_movie,v_universal)
,('Snow White and the Seven Dwarfs',v_movie_dvd,v_movie,v_disney)
,('Spider-Man ',v_movie_dvd,v_movie,v_columbia)
,('Spider-Man 2',v_movie_bluray,v_movie,v_columbia)
,('Spider-Man 3',v_movie_dvd,v_movie,v_columbia)
,('Spider-Man Far from Home',v_movie_bluray,v_movie,v_marvel)
,('Spider-Man Homecoming',v_movie_bluray,v_movie,v_marvel)
,('Star Wars I',v_movie_bluray,v_movie,v_20th)
,('Star Wars II',v_movie_bluray,v_movie,v_20th)
,('Star Wars III',v_movie_bluray,v_movie,v_20th)
,('Star Wars IV',v_movie_bluray,v_movie,v_20th)
,('Star Wars V',v_movie_bluray,v_movie,v_20th)
,('Star Wars VI',v_movie_bluray,v_movie,v_20th)
,('Steel Magnolias',v_movie_dvd,v_movie,NULL)
,('Stephen King''s Rose Red',v_movie_dvd,v_movie,v_20th)
,('Stigmata',v_movie_dvd,v_movie,v_mgm)
,('Sugar and Spice',v_movie_dvd,v_movie,NULL)
,('Suicide squad',v_movie_dvd,v_movie,v_warner)
,('Superbad',v_movie_dvd,v_movie,v_Paramount)
,('Supernatural season five',v_movie_dvd,v_tv_season,v_warner)
,('Talladega Nights',v_movie_dvd,v_movie,NULL)
,('Tangeled',v_movie_dvd,v_movie,v_disney)
,('Tarzan',v_movie_bluray,v_movie,v_disney)
,('The Amityville Horror',v_movie_dvd,v_movie,NULL)
,('The Angry Birds Movie',v_movie_dvd,v_movie,v_columbia)
,('The Aristocats',v_movie_dvd,v_movie,v_disney)
,('The Bachelor',v_movie_dvd,v_movie,NULL)
,('The Benchwarmers',v_movie_dvd,v_movie,NULL)
,('The Best of Adam Sandler',v_movie_dvd,v_movie,NULL)
,('The Big Short',v_movie_dvd,v_movie,NULL)
,('The Big Wedding',v_movie_dvd,v_movie,NULL)
,('The Book of Eli',v_movie_dvd,v_movie,v_warner)
,('The Bounty Hunter',v_movie_dvd,v_movie,NULL)
,('The Cat in the Hat',v_movie_dvd,v_movie,v_universal)
,('The Covenant',v_movie_dvd,v_movie,NULL)
,('The Croods',v_movie_bluray,v_movie,v_dreamworks)
,('The Cutting Edge',v_movie_dvd,v_movie,NULL)
,('The Da Vinci Code',v_movie_dvd,v_movie,NULL)
,('The Devil Wears Prada',v_movie_dvd,v_movie,NULL)
,('The Divine Secrets of the Ya Ya Sisterhood',v_movie_dvd,v_movie,NULL)
,('The Emperor''s New Groove',v_movie_bluray,v_movie,v_disney)
,('The Fast and the Furious: Tokyo Drift',v_movie_dvd,v_movie,NULL)
,('The First Wives',v_movie_dvd,v_movie,NULL)
,('The Forgotten',v_movie_dvd,v_movie,NULL)
,('The Fourth Kind',v_movie_dvd,v_movie,NULL)
,('The Glass House',v_movie_dvd,v_movie,NULL)
,('The Golden Compass',v_movie_dvd,v_movie,NULL)
,('The Golden Girls Season 1',v_movie_dvd,v_tv_season,v_ABC)
,('The Golden Girls Season 2',v_movie_dvd,v_tv_season,v_ABC)
,('The Golden Girls Season 3',v_movie_dvd,v_tv_season,v_ABC)
,('The Golden Girls Season 4',v_movie_dvd,v_tv_season,v_ABC)
,('The Golden Girls Season 5',v_movie_dvd,v_tv_season,v_ABC)
,('The Golden Girls Season 6',v_movie_dvd,v_tv_season,v_ABC)
,('The Golden Girls Season 7',v_movie_dvd,v_tv_season,v_ABC)
,('The Good Dinosaur',v_movie_dvd,v_movie,v_disney)
,('The Goonies',v_movie_dvd,v_movie,NULL)
,('The Hangover',v_movie_dvd,v_movie,NULL)
,('The Haunted Mansion',v_movie_dvd,v_movie,v_disney)
,('The Haunting in Connecticut',v_movie_dvd,v_movie,NULL)
,('The History of the World Part 1',v_movie_dvd,v_movie,v_20th)
,('The Hobbit Trilogy',v_movie_dvd,v_movie,v_warner)
,('The Holiday',v_movie_dvd,v_movie,NULL)
,('The Hunger Games',v_movie_dvd,v_movie,NULL)
,('The Hunger Games Catching Fire',v_movie_dvd,v_movie,NULL)
,('The Hunger Games Mockingjay Part 1',v_movie_dvd,v_movie,NULL)
,('The Hunger Games Mockingjay Part 2',v_movie_dvd,v_movie,NULL)
,('The Huntsman Winters War',v_movie_bluray,v_movie,v_universal)
,('The Illusionist',v_movie_dvd,v_movie,v_20th)
,('The Incredibles',v_movie_dvd,v_movie,v_Pixar)
,('The Incredibles two',v_movie_dvd,v_movie,v_Pixar)
,('The Interpreter',v_movie_dvd,v_movie,v_universal)
,('The Island',v_movie_dvd,v_movie,NULL)
,('The Last House on the Left',v_movie_dvd,v_movie,v_universal)
,('The Lego Batman Movie',v_movie_dvd,v_movie,v_warner)
,('The Lego Movie',v_movie_bluray,v_movie,v_warner)
,('The Lego Movie the Second Part',v_movie_dvd,v_movie,v_warner)
,('The Lego Ninjago Movie',v_movie_bluray,v_movie,v_warner)
,('The Lion King',v_movie_bluray,v_movie,v_disney)
,('The Little Mermaid (Animation)',v_movie_dvd,v_movie,v_disney)
,('The Little Mermaid',v_movie_dvd,v_movie,v_disney)
,('The Little Mermaid',v_movie_bluray,v_movie,v_disney)
,('The Lorax',v_movie_bluray,v_movie,v_universal)
,('The Lord of the Rings The Fellowship of the Ring',v_movie_dvd,v_movie,NULL)
,('The Lord of the Rings The Return of the King',v_movie_dvd,v_movie,NULL)
,('The Lord of the Rings The Two Towers',v_movie_dvd,v_movie,NULL)
,('The Lost World: Jurassic Park',v_movie_dvd,v_movie,NULL)
,('The Maze Runner',v_movie_dvd,v_movie,NULL)
,('The Mist',v_movie_dvd,v_movie,NULL)
,('The Mummy',v_movie_dvd,v_movie,NULL)
,('The Mummy Returns',v_movie_dvd,v_movie,NULL)
,('The Music Man',v_movie_dvd,v_movie,v_warner)
,('The Nanny the complete series',v_movie_dvd,v_tv_season,v_Shout)
,('The Notebook',v_movie_dvd,v_movie,NULL)
,('The Original Christmas Classics',v_movie_bluray,v_movie,v_classic)
,('The Others',v_movie_dvd,v_movie,NULL)
,('The Parent Trap',v_movie_dvd,v_movie,NULL)
,('The Patriot',v_movie_dvd,v_movie,NULL)
,('The Perfect Man',v_movie_dvd,v_movie,NULL)
,('The Pink Panther',v_movie_dvd,v_movie,NULL)
,('The Prestige',v_movie_dvd,v_movie,NULL)
,('The Prince of Egypt',v_movie_dvd,v_movie,v_dreamworks)
,('The Princess and the Frog',v_movie_bluray,v_movie,NULL)
,('The Producers',v_movie_dvd,v_movie,NULL)
,('The Producers (1967)',v_movie_dvd,v_movie,NULL)
,('The Real Housewives of Orange County season four',v_movie_dvd,v_tv_season,v_Bravo)
,('The Real Housewives of Orange County season one',v_movie_dvd,v_tv_season,v_universal)
,('The Real Housewives of Orange County season seven',v_movie_dvd,v_tv_season,v_Bravo)
,('The Road to El Dorado',v_movie_dvd,v_movie,v_dreamworks)
,('The Santa Clause',v_movie_dvd,v_movie,v_disney)
,('The Shaggy Dog',v_movie_dvd,v_movie,v_disney)
,('The Shining',v_movie_dvd,v_movie,v_warner)
,('The Simpsons Movie',v_movie_dvd,v_movie,NULL)
,('The Sisterhood of the Traveling Pants',v_movie_dvd,v_movie,NULL)
,('The Skeleton Key',v_movie_dvd,v_movie,v_universal)
,('The Skulls I',v_movie_dvd,v_movie,v_universal)
,('The Skulls II',v_movie_dvd,v_movie,v_universal)
,('The Skulls III',v_movie_dvd,v_movie,v_universal)
,('The Stepford Wives',v_movie_dvd,v_movie,NULL)
,('The Time Travelers Wife',v_movie_dvd,v_movie,NULL)
,('The Village',v_movie_dvd,v_movie,NULL)
,('The Uninvited',v_movie_dvd,v_movie,NULL)
,('The Wedding Date',v_movie_dvd,v_movie,NULL)
,('The Wizard of Oz',v_movie_dvd,v_movie,v_warner)
,('The Wolf of Wall Street',v_movie_dvd,v_movie,v_Paramount)
,('Thirteen Ghosts',v_movie_dvd,v_movie,v_warner)
,('Thor Ragnarok',v_movie_bluray,v_movie,v_marvel)
,('Three Amigos',v_movie_dvd,v_movie,v_HBO)
,('Titanic',v_movie_dvd,v_movie,NULL)
,('Toy story',v_movie_bluray,v_movie,v_disney)
,('Toy story three',v_movie_bluray,v_movie,v_disney)
,('Toy story two',v_movie_bluray,v_movie,v_disney)
,('Transformers',v_movie_dvd,v_movie,NULL)
,('Tropic Thunder',v_movie_bluray,v_movie,v_dreamworks)
,('Twilight ',v_movie_dvd,v_movie,NULL)
,('Twilight Breaking Down Part 2',v_movie_dvd,v_movie,NULL)
,('Twilight New Moon',v_movie_dvd,v_movie,NULL)
,('Up',v_movie_dvd,v_movie,v_Pixar)
,('V the complete series',v_movie_dvd,v_tv_season,v_warner)
,('Vacation',v_movie_dvd,v_movie,NULL)
,('Vegas Vacation',v_movie_dvd,v_movie,NULL)
,('Venom',v_movie_bluray,v_movie,v_columbia)
,('Wanted',v_movie_dvd,v_movie,NULL)
,('Water for Elephants',v_movie_dvd,v_movie,NULL)
,('Wedding Crashers',v_movie_dvd,v_movie,NULL)
,('What a Girl Wants',v_movie_dvd,v_movie,NULL)
,('Willy Wonka and the Chocolate Factory',v_movie_dvd,v_movie,v_warner)
,('Women vs. Men',v_movie_dvd,v_movie,NULL)
,('Wonder Woman',v_movie_dvd,v_movie,v_warner)
,('Yellowjackets season one',v_movie_dvd,v_tv_season,v_Showtime)
,('Yogi Bear',v_movie_dvd,v_movie,v_warner)
,('You''ve got Mail',v_movie_dvd,v_movie,v_warner);

end $$;
