  # TODO: Update Static HTML Pages for User Avatar

## Overview
Update all static HTML pages in `public/static-pages/` to:
- Use `currentUser` localStorage key (consistent with React app)
- Show user avatar circle with initials when logged in
- Hide login button when logged in
- Add logout functionality

## Files to Update
- [x] about.html
- [x] adminstorage.html
- [x] competitions.html
- [x] index.html (change from Supabase to localStorage)
- [x] internships.html
- [x] jobs.html (change from 'loggedInUser' to 'currentUser')
- [x] leadership.html
- [x] login-refactor.html
- [x] posts.html
- [x] profile.html
- [x] signup-details.html (no navbar/auth section to update)
- [x] storage.html

## Implementation Details
- Add profile container with avatar circle (40px, purple background, white text)
- Use `getInitials(full_name)` function
- Check `localStorage.getItem('currentUser')` on load
- If user exists, show avatar, hide login button
- Add dropdown menu for profile and logout
- Logout removes 'currentUser' and redirects to login.html

## Testing
- Test login flow on research page (React app)
- Verify avatar shows on static pages after login
- Test logout functionality
