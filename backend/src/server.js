require('dotenv').config();

const express = require('express');
const cors = require('cors');
const { query, getPool } = require('./db');

const app = express();
const port = Number(process.env.PORT || 8081);

app.use(cors());
app.use(express.json());

function normalizeBool(value, fallback = false) {
  if (typeof value === 'boolean') return value;
  if (typeof value === 'number') return value !== 0;
  if (typeof value === 'string') {
    return ['true', '1', 'yes', 'on'].includes(value.toLowerCase());
  }
  return fallback;
}

async function fetchAccountById(id) {
  const result = await query(`
    SELECT
      Id,
      FirstName,
      LastName,
      FullName,
      Email,
      Phone,
      [Password],
      [Role],
      Gender,
      DateOfBirth,
      Country,
      City,
      [Address],
      Bio,
      AvatarPath,
      NotificationsEnabled
    FROM dbo.Accounts
    WHERE Id = @id
  `, { id });
  return result.recordset[0];
}

async function fetchJourneyById(id) {
  const result = await query(`
    SELECT
      Id,
      AccountId,
      Title,
      Subtitle,
      Price,
      [Status],
      StartDate,
      EndDate,
      Stops,
      DaysLabel,
      ImagePath
    FROM dbo.Journeys
    WHERE Id = @id
  `, { id });
  return result.recordset[0];
}

async function fetchFeaturedTourById(id) {
  const result = await query(`
    SELECT
      Id,
      Title,
      DateLabel,
      DaysLabel,
      Price,
      Likes,
      ImagePath
    FROM dbo.FeaturedTours
    WHERE Id = @id
  `, { id });
  return result.recordset[0];
}

async function fetchTourGuideById(id) {
  const result = await query(`
    SELECT
      Id,
      AccountId,
      DisplayName,
      City,
      Country,
      Reviews,
      Rating,
      ImagePath,
      IsFeatured
    FROM dbo.TourGuides
    WHERE Id = @id
  `, { id });
  return result.recordset[0];
}

app.get('/health', async (req, res) => {
  try {
    await getPool();
    res.json({
      status: 'ok',
      database: process.env.DB_NAME || 'Fellow4U',
      port,
    });
  } catch (error) {
    res.status(500).json({
      status: 'error',
      message: error.message,
    });
  }
});

app.get('/accounts', async (req, res, next) => {
  try {
    const result = await query(`
      SELECT
        Id,
        FirstName,
        LastName,
        FullName,
        Email,
        Phone,
        [Role],
        Gender,
        DateOfBirth,
        Country,
        City,
        [Address],
        Bio,
        AvatarPath,
        NotificationsEnabled
      FROM dbo.Accounts
      ORDER BY Id
    `);
    res.json({ data: result.recordset });
  } catch (error) {
    next(error);
  }
});

app.get('/accounts/:id', async (req, res, next) => {
  try {
    const account = await fetchAccountById(Number(req.params.id));
    if (!account) {
      return res.status(404).json({ message: 'Account not found' });
    }

    res.json(account);
  } catch (error) {
    next(error);
  }
});

app.put('/accounts/:id', async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    const existing = await fetchAccountById(id);
    if (!existing) {
      return res.status(404).json({ message: 'Account not found' });
    }

    const merged = {
      firstName: req.body.firstName ?? existing.FirstName,
      lastName: req.body.lastName ?? existing.LastName,
      fullName: req.body.fullName ?? `${req.body.firstName ?? existing.FirstName} ${req.body.lastName ?? existing.LastName ?? ''}`.trim(),
      email: req.body.email ?? existing.Email,
      phone: req.body.phone ?? existing.Phone,
      password: req.body.password ?? existing.Password,
      role: req.body.role ?? existing.Role,
      gender: req.body.gender ?? existing.Gender,
      dateOfBirth: req.body.dateOfBirth ?? existing.DateOfBirth,
      country: req.body.country ?? existing.Country,
      city: req.body.city ?? existing.City,
      address: req.body.address ?? existing.Address,
      bio: req.body.bio ?? existing.Bio,
      avatarPath: req.body.avatarPath ?? existing.AvatarPath,
      notificationsEnabled: req.body.notificationsEnabled ?? existing.NotificationsEnabled,
    };

    await query(`
      UPDATE dbo.Accounts
      SET
        FirstName = @firstName,
        LastName = @lastName,
        FullName = @fullName,
        Email = @email,
        Phone = @phone,
        [Password] = @password,
        [Role] = @role,
        Gender = @gender,
        DateOfBirth = @dateOfBirth,
        Country = @country,
        City = @city,
        [Address] = @address,
        Bio = @bio,
        AvatarPath = @avatarPath,
        NotificationsEnabled = @notificationsEnabled,
        UpdatedAt = SYSUTCDATETIME()
      WHERE Id = @id
    `, {
      id,
      ...merged,
      notificationsEnabled: normalizeBool(merged.notificationsEnabled, true),
    });

    res.json(await fetchAccountById(id));
  } catch (error) {
    next(error);
  }
});

app.get('/accounts/:id/journeys', async (req, res, next) => {
  try {
    const accountId = Number(req.params.id);
    const accountResult = await query(`
      SELECT Id, FullName, Email, [Role], City, Country
      FROM dbo.Accounts
      WHERE Id = @id
    `, { id: accountId });

    const account = accountResult.recordset[0];
    if (!account) {
      return res.status(404).json({ message: 'Account not found' });
    }

    const journeysResult = await query(`
      SELECT
        Id,
        AccountId,
        Title,
        Subtitle,
        Price,
        [Status],
        StartDate,
        EndDate,
        Stops,
        DaysLabel,
        ImagePath
      FROM dbo.Journeys
      WHERE AccountId = @accountId
      ORDER BY Id
    `, { accountId });

    res.json({
      account,
      data: journeysResult.recordset,
    });
  } catch (error) {
    next(error);
  }
});

app.get('/tour_guides', async (req, res, next) => {
  try {
    const result = await query(`
      SELECT
        tg.Id,
        tg.AccountId,
        tg.DisplayName AS name,
        tg.City,
        tg.Country,
        tg.Reviews,
        tg.Rating,
        tg.ImagePath,
        a.Email,
        a.Phone,
        a.Bio
      FROM dbo.TourGuides tg
      INNER JOIN dbo.Accounts a ON a.Id = tg.AccountId
      ORDER BY tg.Id
    `);

    res.json({ data: result.recordset });
  } catch (error) {
    next(error);
  }
});

app.get('/tour_guides/:id', async (req, res, next) => {
  try {
    const result = await query(`
      SELECT
        tg.Id,
        tg.AccountId,
        tg.DisplayName AS name,
        tg.City,
        tg.Country,
        tg.Reviews,
        tg.Rating,
        tg.ImagePath,
        a.FirstName,
        a.LastName,
        a.FullName,
        a.Email,
        a.Phone,
        a.Gender,
        a.DateOfBirth,
        a.Country AS AccountCountry,
        a.City AS AccountCity,
        a.Address,
        a.Bio
      FROM dbo.TourGuides tg
      INNER JOIN dbo.Accounts a ON a.Id = tg.AccountId
      WHERE tg.Id = @id
    `, { id: Number(req.params.id) });

    const guide = result.recordset[0];
    if (!guide) {
      return res.status(404).json({ message: 'Guide not found' });
    }

    res.json(guide);
  } catch (error) {
    next(error);
  }
});

app.put('/tour_guides/:id', async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    const existing = await fetchTourGuideById(id);
    if (!existing) {
      return res.status(404).json({ message: 'Guide not found' });
    }

    const merged = {
      displayName: req.body.name ?? req.body.displayName ?? existing.DisplayName,
      city: req.body.city ?? existing.City,
      country: req.body.country ?? existing.Country,
      reviews: req.body.reviews ?? existing.Reviews,
      rating: req.body.rating ?? existing.Rating,
      imagePath: req.body.imagePath ?? existing.ImagePath,
      isFeatured: req.body.isFeatured ?? existing.IsFeatured,
    };

    await query(`
      UPDATE dbo.TourGuides
      SET
        DisplayName = @displayName,
        City = @city,
        Country = @country,
        Reviews = @reviews,
        Rating = @rating,
        ImagePath = @imagePath,
        IsFeatured = @isFeatured,
        UpdatedAt = SYSUTCDATETIME()
      WHERE Id = @id
    `, {
      id,
      ...merged,
      isFeatured: normalizeBool(merged.isFeatured, false),
    });

    const result = await query(`
      SELECT
        tg.Id,
        tg.AccountId,
        tg.DisplayName AS name,
        tg.City,
        tg.Country,
        tg.Reviews,
        tg.Rating,
        tg.ImagePath
      FROM dbo.TourGuides tg
      WHERE tg.Id = @id
    `, { id });

    res.json(result.recordset[0]);
  } catch (error) {
    next(error);
  }
});

app.get('/journeys', async (req, res, next) => {
  try {
    const accountId = req.query.accountId ? Number(req.query.accountId) : null;
    const bind = {};
    let sqlText = `
      SELECT
        Id,
        AccountId,
        Title,
        Subtitle,
        Price,
        [Status],
        StartDate,
        EndDate,
        Stops,
        DaysLabel,
        ImagePath
      FROM dbo.Journeys
    `;

    if (accountId) {
      sqlText += ' WHERE AccountId = @accountId';
      bind.accountId = accountId;
    }

    sqlText += ' ORDER BY Id';

    const result = await query(sqlText, bind);
    res.json({ data: result.recordset });
  } catch (error) {
    next(error);
  }
});

app.get('/journeys/:id', async (req, res, next) => {
  try {
    const journey = await fetchJourneyById(Number(req.params.id));
    if (!journey) {
      return res.status(404).json({ message: 'Journey not found' });
    }

    res.json(journey);
  } catch (error) {
    next(error);
  }
});

app.put('/journeys/:id', async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    const existing = await fetchJourneyById(id);
    if (!existing) {
      return res.status(404).json({ message: 'Journey not found' });
    }

    const merged = {
      accountId: req.body.accountId ?? existing.AccountId,
      title: req.body.title ?? existing.Title,
      subtitle: req.body.subtitle ?? existing.Subtitle,
      price: req.body.price ?? existing.Price,
      status: req.body.status ?? existing.Status,
      startDate: req.body.startDate ?? existing.StartDate,
      endDate: req.body.endDate ?? existing.EndDate,
      stops: req.body.stops ?? existing.Stops,
      daysLabel: req.body.daysLabel ?? existing.DaysLabel,
      imagePath: req.body.imagePath ?? existing.ImagePath,
    };

    await query(`
      UPDATE dbo.Journeys
      SET
        AccountId = @accountId,
        Title = @title,
        Subtitle = @subtitle,
        Price = @price,
        [Status] = @status,
        StartDate = @startDate,
        EndDate = @endDate,
        Stops = @stops,
        DaysLabel = @daysLabel,
        ImagePath = @imagePath,
        UpdatedAt = SYSUTCDATETIME()
      WHERE Id = @id
    `, { id, ...merged });

    res.json(await fetchJourneyById(id));
  } catch (error) {
    next(error);
  }
});

app.get('/featured_tours', async (req, res, next) => {
  try {
    const result = await query(`
      SELECT
        Id,
        Title,
        DateLabel,
        DaysLabel,
        Price,
        Likes,
        ImagePath
      FROM dbo.FeaturedTours
      ORDER BY Id
    `);
    res.json({ data: result.recordset });
  } catch (error) {
    next(error);
  }
});

app.put('/featured_tours/:id', async (req, res, next) => {
  try {
    const id = Number(req.params.id);
    const existing = await fetchFeaturedTourById(id);
    if (!existing) {
      return res.status(404).json({ message: 'Featured tour not found' });
    }

    const merged = {
      title: req.body.title ?? existing.Title,
      dateLabel: req.body.dateLabel ?? existing.DateLabel,
      daysLabel: req.body.daysLabel ?? existing.DaysLabel,
      price: req.body.price ?? existing.Price,
      likes: req.body.likes ?? existing.Likes,
      imagePath: req.body.imagePath ?? existing.ImagePath,
    };

    await query(`
      UPDATE dbo.FeaturedTours
      SET
        Title = @title,
        DateLabel = @dateLabel,
        DaysLabel = @daysLabel,
        Price = @price,
        Likes = @likes,
        ImagePath = @imagePath,
        UpdatedAt = SYSUTCDATETIME()
      WHERE Id = @id
    `, { id, ...merged });

    res.json(await fetchFeaturedTourById(id));
  } catch (error) {
    next(error);
  }
});

app.get('/notifications', async (req, res, next) => {
  try {
    const accountId = req.query.accountId ? Number(req.query.accountId) : 1;
    const result = await query(`
      SELECT
        Id,
        AccountId,
        Title,
        DateLabel,
        Type,
        BadgeColor,
        BadgeIcon,
        AvatarPath,
        IsUnread
      FROM dbo.Notifications
      WHERE AccountId = @accountId
      ORDER BY Id
    `, { accountId });
    res.json({ data: result.recordset });
  } catch (error) {
    next(error);
  }
});

app.use((error, req, res, next) => {
  res.status(500).json({
    message: 'Internal server error',
    error: error.message,
  });
});

app.listen(port, async () => {
  try {
    await getPool();
    console.log(`Fellow4U backend is running on http://localhost:${port}`);
  } catch (error) {
    console.error('Database connection failed:', error.message);
  }
});
