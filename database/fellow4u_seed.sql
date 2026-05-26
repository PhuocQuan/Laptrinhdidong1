USE Fellow4U;
GO

SET IDENTITY_INSERT dbo.Accounts ON;
INSERT INTO dbo.Accounts
    (Id, FirstName, LastName, FullName, Email, Phone, [Password], [Role], Gender, DateOfBirth, Country, City, [Address], Bio, AvatarPath, NotificationsEnabled)
VALUES
    (1, N'Huynh', N'Quan', N'Huynh Quan', N'huynhphuocquan2005@gmail.com', N'+84 987 654 321', N'Quan1092005@', N'traveler', N'Male', '2005-09-01', N'Vietnam', N'Da Nang', N'Lien Chieu District, Da Nang', N'Love travel, food tours, and discovering local experiences.', NULL, 1),
    (2, N'Tuan', N'Tran', N'Tuan Tran', N'tuantran@fellow4u.test', N'+84 901 111 222', N'123456', N'guide', N'Male', '1996-02-12', N'Vietnam', N'Da Nang', N'Hai Chau District, Da Nang', N'Local guide specialized in Da Nang and Hoi An tours.', N'lib/media/Tuan.png', 1),
    (3, N'Emmy', N'', N'Emmy', N'emmy@fellow4u.test', N'+84 902 222 333', N'123456', N'guide', N'Female', '1998-05-20', N'Vietnam', N'Hanoi', N'Ba Dinh District, Hanoi', N'Food and culture guide based in Hanoi.', N'lib/media/Emmy.png', 1),
    (4, N'Linh', N'Hana', N'Linh Hana', N'linhhana@fellow4u.test', N'+84 903 333 444', N'123456', N'guide', N'Female', '1997-11-09', N'Vietnam', N'Da Nang', N'Thanh Khe District, Da Nang', N'Nature and photography tour guide.', N'lib/media/Linh.png', 1),
    (5, N'Khai', N'Ho', N'Khai Ho', N'khaiho@fellow4u.test', N'+84 904 444 555', N'123456', N'guide', N'Male', '1995-07-14', N'Vietnam', N'Ho Chi Minh', N'District 1, Ho Chi Minh City', N'City explorer and history-focused tour guide.', N'lib/media/Khai.png', 1),
    (6, N'Pena', N'Valdez', N'Pena Valdez', N'pena@fellow4u.test', N'+84 905 111 222', N'123456', N'traveler', N'Female', '1997-03-11', N'Vietnam', N'Da Nang', N'Son Tra District, Da Nang', N'Friend list contact.', N'lib/media/Valdez.png', 1),
    (7, N'Gil', N'Hajoon', N'Gil Hajoon', N'gil@fellow4u.test', N'+84 905 222 333', N'123456', N'traveler', N'Female', '1998-01-18', N'Vietnam', N'Hanoi', N'Tay Ho District, Hanoi', N'Friend list contact.', N'lib/media/Gil.png', 1),
    (8, N'Fitz', N'Gerald', N'Fitzgerald', N'fitz@fellow4u.test', N'+84 905 333 444', N'123456', N'traveler', N'Male', '1996-08-10', N'Vietnam', N'Da Nang', N'Hai Chau District, Da Nang', N'Friend list contact.', N'lib/media/Fitz.png', 1),
    (9, N'Kerri', N'Barber', N'KerriBarber', N'kerri@fellow4u.test', N'+84 905 444 555', N'123456', N'traveler', N'Female', '1994-12-20', N'Vietnam', N'Ho Chi Minh', N'District 3, Ho Chi Minh City', N'Friend list contact.', N'lib/media/Kerri.png', 1),
    (10, N'White', N'Castaneda', N'WhiteCastaneda', N'white@fellow4u.test', N'+84 905 555 666', N'123456', N'traveler', N'Female', '1995-10-15', N'Vietnam', N'Da Nang', N'Ngu Hanh Son District, Da Nang', N'Friend list contact.', N'lib/media/White.png', 1);
SET IDENTITY_INSERT dbo.Accounts OFF;
GO

SET IDENTITY_INSERT dbo.TourGuides ON;
INSERT INTO dbo.TourGuides
    (Id, AccountId, DisplayName, City, Country, Reviews, Rating, ImagePath, IsFeatured)
VALUES
    (1, 2, N'Tuan Tran', N'Danang', N'Vietnam', 127, 4.8, N'lib/media/Tuan.png', 1),
    (2, 3, N'Emmy', N'Hanoi', N'Vietnam', 89, 4.7, N'lib/media/Emmy.png', 1),
    (3, 4, N'Linh Hana', N'Danang', N'Vietnam', 127, 4.6, N'lib/media/Linh.png', 1),
    (4, 5, N'Khai Ho', N'Ho Chi Minh', N'Vietnam', 127, 4.5, N'lib/media/Khai.png', 1);
SET IDENTITY_INSERT dbo.TourGuides OFF;
GO

SET IDENTITY_INSERT dbo.Journeys ON;
INSERT INTO dbo.Journeys
    (Id, AccountId, Title, Subtitle, Price, [Status], StartDate, EndDate, Stops, DaysLabel, ImagePath)
VALUES
    (1, 1, N'Da Nang - Hoi An Discovery', N'3D 2N, 2 stops', 500.00, N'upcoming', '2026-05-02', '2026-05-04', 2, N'3D 2N', N'lib/media/Mask Group (1).png'),
    (2, 1, N'Melbourne - Sydney', N'3D 2N, 2 stops', 600.00, N'saved', '2026-06-12', '2026-06-14', 2, N'3D 2N', N'lib/media/Mask Group (10).png'),
    (3, 1, N'Hanoi - Ha Long Bay', N'3 days', 300.00, N'saved', '2026-07-01', '2026-07-03', 2, N'3 days', N'lib/media/Mask Group (9).png'),
    (4, 2, N'Private Da Nang Food Tour', N'1D, evening route', 120.00, N'active', '2026-04-24', '2026-04-24', 4, N'1 day', N'lib/media/Mask Group (3).png'),
    (5, 3, N'Hanoi Old Quarter Walk', N'1D cultural walk', 95.00, N'active', '2026-04-25', '2026-04-25', 3, N'1 day', N'lib/media/Mask Group (4).png'),
    (6, 4, N'Ba Na Hills Photo Tour', N'1D photography trip', 140.00, N'active', '2026-04-27', '2026-04-27', 2, N'1 day', N'lib/media/Mask Group (7).png'),
    (7, 2, N'2 Hour Bicycle Tour exploring Hoian', N'Hoian, Vietnam', 80.00, N'published', '2026-05-10', '2026-05-10', 2, N'2 hours', N'lib/media/Mask Group (3).png'),
    (8, 2, N'Food tour in Danang', N'Danang, Vietnam', 95.00, N'published', '2026-05-15', '2026-05-15', 4, N'1 evening', N'lib/media/Mask Group (4).png');
SET IDENTITY_INSERT dbo.Journeys OFF;
GO

SET IDENTITY_INSERT dbo.FeaturedTours ON;
INSERT INTO dbo.FeaturedTours
    (Id, Title, [DateLabel], DaysLabel, Price, Likes, ImagePath)
VALUES
    (1, N'Da Nang - Ba Na - Hoi An', N'Jan 30, 2020', N'3 days', 400.00, 1247, N'lib/media/Mask Group (7).png'),
    (2, N'Melbourne - Sydney', N'Jan 30, 2020', N'3 days', 600.00, 1247, N'lib/media/Mask Group (10).png'),
    (3, N'Hanoi - Ha Long Bay', N'Jan 30, 2020', N'3 days', 300.00, 1247, N'lib/media/Mask Group (9).png');
SET IDENTITY_INSERT dbo.FeaturedTours OFF;
GO

SET IDENTITY_INSERT dbo.Notifications ON;
INSERT INTO dbo.Notifications
    (Id, AccountId, Title, [DateLabel], Type, BadgeColor, BadgeIcon, AvatarPath, IsUnread)
VALUES
    (1, 1, N'Tuan Tran accepted your request for the trip in Danang, Vietnam on Jan 20, 2020', N'Jan 16', N'accept', N'#7AC143', N'favorite_outline', N'lib/media/Tuan.png', 1),
    (2, 1, N'Emmy sent you an offer for the trip in Ho Chi Minh, Vietnam on Feb 12, 2020', N'Jan 16', N'offer', N'#FFC107', N'description_outlined', N'lib/media/Emmy.png', 1),
    (3, 1, N'Thanks! Your trip in Danang, Vietnam on Jan 20, 2020 has been finished. Please leave a review for the guide Tuan Tran.', N'Jan 24', N'review', N'#4B88FF', N'edit_outlined', NULL, 1);
SET IDENTITY_INSERT dbo.Notifications OFF;
GO
