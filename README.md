# CI/CD pipeline with GitHub Actions (AkOps Labs build project)

Build the pipeline a real team would use: every push is linted and tested, and every change on `main` is packaged
as a Docker image and published to the GitHub Container Registry, tagged with the commit.

**Level:** Intermediate · **Time:** about 1.5 hours · **Skills:** GitHub Actions, jobs and needs, permissions, GHCR, image tags

## How this works

1. This is your own copy of the project: made with **Use this template** on GitHub, or pushed from the AkOps Labs browser terminal.
2. Work in **GitHub Codespaces** or clone it. You can also edit the workflow file straight on github.com.
3. When your **CI** workflow finishes, the **AkOps check** runs and checks your pipeline and its result.
4. Back on AkOps Labs, paste your repository link and press **Check my project**. Then share your badge on LinkedIn.

> Don't edit `.github/workflows/akops-check.yml` or `tests-akops/`. The app, tests and `Dockerfile` are ready.

## Your task

Create `.github/workflows/ci.yml`:

1. `name: CI`, running on `push` and `pull_request`.
2. A job **`test`** on `ubuntu-latest` that checks out the code, sets up Node 20 (`actions/setup-node`), then runs
   `npm run lint` and `npm test`.
3. A job **`build`** that:
   - waits for the tests: `needs: test`
   - runs only on main: `if: github.ref == 'refs/heads/main'`
   - may publish packages: `permissions: { contents: read, packages: write }`
   - logs in to `ghcr.io` with `${{ github.actor }}` and `${{ secrets.GITHUB_TOKEN }}`
   - builds and pushes `ghcr.io/<your-user>/<repo>:${{ github.sha }}` (and `:latest` if you like)

Useful actions: `actions/checkout@v4`, `actions/setup-node@v4`, `docker/login-action@v3`, `docker/build-push-action@v6`.
Image names on GHCR must be lower-case.

## Try it locally first

```bash
npm run lint
npm test
docker build -t cicd-app . && docker run -p 3000:3000 cicd-app
```

## Push and finish

Push to `main`. In the **Actions** tab you should see **CI** go green, then **AkOps check**.
Your image appears under **Packages** on your GitHub profile.

## Ideas for your LinkedIn post

- A screenshot of your green pipeline
- Why the build job `needs` the test job
- Why images are tagged with the commit SHA instead of only `latest`
