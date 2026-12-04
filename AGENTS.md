# cococool13 (GitHub profile)

Builds the profile README images. `npm test` tests the builder. Nothing refreshes them on a schedule; rebuild by hand:

The README loads the images from the `output` branch: a one-commit branch holding only the contents of `assets/`, force-pushed each time (the old publish step is in `git log -p -- .github/workflows/profile.yml`). That force-push needs Cohen's yes.
