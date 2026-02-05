# Plan to Change View from Bonsa to NiceAdmin

## Information Gathered
- Current layout: `resources/views/layouts/app.blade.php` uses Bonsa design with navbar, main content, footer.
- New template: NiceAdmin HTML structure from `initemplate/index.html`.
- Assets: Referenced in HTML but not present in `initemplate`. User confirmed they are in `initemplate/assets/css`, but directory listing shows no assets folder. Need to copy NiceAdmin assets to `public/assets`.

## Plan
- [x] Copy NiceAdmin assets to `public/assets` (download full template if necessary).
- [x] Update `resources/views/layouts/app.blade.php` to NiceAdmin structure, converting HTML to Blade with dynamic navigation.
- [x] Update `resources/views/dashboard.blade.php` to match NiceAdmin dashboard layout.
- [] Update other view files if needed to match new layout.
- [] Test the application.

## Dependent Files to be edited
- `resources/views/layouts/app.blade.php`
- `resources/views/dashboard.blade.php`
- Possibly other view files extending the layout.

## Followup steps
- Download NiceAdmin assets from https://bootstrapmade.com/nice-admin-bootstrap-admin-html-template/ and copy to `public/assets`.
- Run `php artisan serve` to test the new layout.
- Adjust any view content to fit the new structure.
