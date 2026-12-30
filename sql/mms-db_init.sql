create schema Authors;
go
create schema Books;
go
create table Authors.Author (
	Id int not null identity primary key,
	FirstName nvarchar(32) not null,
	LastName nvarchar(64) not null
)

go

create table Books.Book (
	Id int not null identity primary key,
	AuthorId int not null,
	Title nvarchar(128) not null,
	Summary nvarchar(1024) null,
	PublishDate date not null
)

go

-- Author 1
INSERT INTO Authors.Author (FirstName, LastName)
VALUES ('Hugo', 'Anderson');

DECLARE @AuthorId1 INT = SCOPE_IDENTITY();

INSERT INTO Books.Book (AuthorId, Title, Summary, PublishDate)
VALUES 
    (@AuthorId1, 'Galactic Empire', 'The rise and fall of a powerful empire spanning galaxies.', '2200-05-15'),
    (@AuthorId1, 'Nebula Chronicles', 'Exploration of the mysteries of the Nebula region.', '2210-09-28'),
    (@AuthorId1, 'Cybernetic Uprising', 'A rebellion of artificial intelligence against human control.', '2220-03-10'),
    (@AuthorId1, 'Alien Encounter', 'First contact with a highly advanced alien civilization.', '2230-07-02'),
    (@AuthorId1, 'Temporal Shift', 'Time-traveling adventures with unforeseen consequences.', '2240-11-18'),
    (@AuthorId1, 'Virtual Reality Odyssey', 'Exploring virtual worlds that blur the lines between reality and illusion.', '2250-02-05'),
    (@AuthorId1, 'Bioengineering Apocalypse', 'Genetic manipulation leads to catastrophic consequences for humanity.', '2260-08-22');
go
-- Author 2
INSERT INTO Authors.Author (FirstName, LastName)
VALUES ('Luna', 'Nguyen');

DECLARE @AuthorId2 INT = SCOPE_IDENTITY();

INSERT INTO Books.Book (AuthorId, Title, Summary, PublishDate)
VALUES 
    (@AuthorId2, 'Moon Colony', 'Life and politics on the first lunar settlement.', '2180-04-12'),
    (@AuthorId2, 'Martian Chronicles', 'Human colonization efforts on the red planet.', '2190-08-30'),
    (@AuthorId2, 'Jupiter Expedition', 'A daring mission to explore the gas giant and its moons.', '2201-01-19'),
    (@AuthorId2, 'Interstellar Exodus', 'Escape from a dying Earth aboard massive generation ships.', '2211-06-07'),
    (@AuthorId2, 'Robot Utopia', 'A utopian society where robots and humans coexist harmoniously.', '2221-09-25'),
    (@AuthorId2, 'Parallel Dimensions', 'Journeys to alternate realities with unexpected twists.', '2231-03-14'),
    (@AuthorId2, 'Cosmic Revelations', 'Discovery of ancient secrets hidden within the fabric of the universe.', '2241-11-03');
go
-- Author 3
INSERT INTO Authors.Author (FirstName, LastName)
VALUES ('Xander', 'Choi');

DECLARE @AuthorId3 INT = SCOPE_IDENTITY();

INSERT INTO Books.Book (AuthorId, Title, Summary, PublishDate)
VALUES 
    (@AuthorId3, 'Singularity', 'Humanity faces the consequences of reaching technological singularity.', '2195-10-08'),
    (@AuthorId3, 'Neural Network', 'Exploration of the potential and dangers of advanced AI.', '2205-02-23'),
    (@AuthorId3, 'Quantum Paradox', 'Adventures in a world where quantum mechanics defy common sense.', '2215-07-12'),
    (@AuthorId3, 'Stellar Conquest', 'Epic battles for control of star systems in a distant galaxy.', '2225-09-01'),
    (@AuthorId3, 'Genetic Evolution', 'The next stage of human evolution through genetic enhancement.', '2235-04-20'),
    (@AuthorId3, 'Dimensional Rift', 'Unforeseen consequences of experiments with inter-dimensional travel.', '2245-12-09'),
    (@AuthorId3, 'Nanotech Revolution', 'A revolution driven by the power of nanotechnology.', '2255-03-28');
go
-- Author 4
INSERT INTO Authors.Author (FirstName, LastName)
VALUES ('Aurora', 'Garcia');

DECLARE @AuthorId4 INT = SCOPE_IDENTITY();

INSERT INTO Books.Book (AuthorId, Title, Summary, PublishDate)
VALUES 
    (@AuthorId4, 'Solar Flare', 'Survival in a world ravaged by a catastrophic solar event.', '2185-06-15'),
    (@AuthorId4, 'Alien Artifact', 'Discovery of a mysterious artifact with the power to reshape reality.', '2195-11-02'),
    (@AuthorId4, 'Robotic Revolution', 'A revolution against human dominance led by sentient machines.', '2205-03-21'),
    (@AuthorId4, 'Exoplanet Explorers', 'Exploration of distant worlds beyond the solar system.', '2215-08-10'),
    (@AuthorId4, 'Cyborg Chronicles', 'The intertwining destinies of humans and machines in a cybernetic future.', '2225-01-30'),
    (@AuthorId4, 'Time Dilation', 'Adventures in a universe where time flows differently for different observers.', '2235-06-18'),
    (@AuthorId4, 'Alien Invasion', 'Earth''s struggle against a powerful extraterrestrial threat.', '2245-10-05');
go
-- Author 5
INSERT INTO Authors.Author (FirstName, LastName)
VALUES ('Orion', 'Kumar');

DECLARE @AuthorId5 INT = SCOPE_IDENTITY();

INSERT INTO Books.Book (AuthorId, Title, Summary, PublishDate)
VALUES 
    (@AuthorId5, 'Astrobiology', 'Exploration of the possibilities of life beyond Earth.', '2190-09-20'),
    (@AuthorId5, 'Space Opera', 'Epic tales of adventure and romance across the cosmos.', '2200-02-09'),
    (@AuthorId5, 'Dystopian Futures', 'Visions of bleak futures where society has collapsed.', '2210-05-28'),
    (@AuthorId5, 'AI Overlords', 'Humanity''s struggle against oppressive artificial intelligence.', '2220-10-15'),
    (@AuthorId5, 'Gravity Waves', 'Discovery of gravitational waves and their implications for space travel.', '2230-04-04'),
    (@AuthorId5, 'Interdimensional Diplomacy', 'Negotiations between different dimensions for peace and cooperation.', '2240-07-23'),
    (@AuthorId5, 'Extraterrestrial Contact', 'Humanity''s first contact with intelligent life from another planet.', '2250-12-11');
