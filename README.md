# Mama Njeri's Kitchen

A one-page responsive website for Mama Njeri's Kitchen, a Kenyan restaurant in Westlands, Nairobi. Customers can view the menu and offers, see the opening hours and gallery, and book a table online. Bookings are saved in a MySQL database.

## Sections

- Navigation bar and home banner
- About Us and Services
- Food and Drinks menu
- Opening Hours (shows if the restaurant is open right now)
- Gallery (click a photo to enlarge it)
- Special Offers
- Reservation form
- Testimonials
- Contact information with a map

## Technologies used

- **HTML** for the page structure
- **CSS** for the design and the responsive layout (Flexbox, Grid and media queries)
- **JavaScript** for the mobile menu, menu tabs, gallery lightbox, opening hours and form validation
- **PHP** to check the reservation details and save them to the database
- **MySQL** (through XAMPP) to store the reservations

## Folder structure

```
Mama-Njeri-Kitchen/
├── index.php              opens the website
├── html/index.html        the website page
├── css/style.css          styles
├── javascript/script.js   JavaScript
├── php/
│   ├── config.php            database settings
│   ├── reserve.php           saves reservations
│   └── view_reservations.php shows all reservations
├── images/                photos and photo credits
└── database/
    └── mama_njeri_kitchen.sql
```

## How to run it

1. Install XAMPP and start **Apache** and **MySQL** in the XAMPP Control Panel.
2. Copy the `Mama-Njeri-Kitchen` folder into `C:\xampp\htdocs\`.
3. Open `http://localhost/phpmyadmin`, go to the **Import** tab, choose `database/mama_njeri_kitchen.sql` and click **Go**.
4. Open `http://localhost/Mama-Njeri-Kitchen/` in your browser.
5. To see the saved bookings, open `http://localhost/Mama-Njeri-Kitchen/php/view_reservations.php`.

## Photos

The photos are from Wikimedia Commons. The authors and licences are listed in `images/CREDITS.md`.
