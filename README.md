# plf

The Production Level Flutter Project

## VCS

### Workflow
The workflow that we are using is [Gitflow Workflow](https://www.atlassian.com/git/tutorials/comparing-workflows/gitflow-workflow)
Since our project has 3 environments, our top-level branches are:
* `main` --> The release branch (versioned with tags)
* `staging` —> The branch for demo-ing pre-release functionality
* `develop` —> The development branch

Ex for adding a new feature:
* Create a branch from `develop`
* Implement functionality
* Merge back to `develop` via PULL REQUEST

Stable development builds are automatically deployed to `staging`.
Build that have been validated in staging can be promoted (and merged) to `main`.

For versioning releases, we make use of [SemVer](http://semver.org/).

### Branching strategy
The branches that we use for development purposes follow the structure:
`${scope}/${ticketId}/${HumanlyReadableBranchName}`

Ex:
- feature/PLF-047/Appointments
- fix/PLF-048/HomePageRenderIssue

The possible `scopes` for a branch can be:
* `feature/` --> Suffix denoting a feature branch
* `refactor/` —> Suffix denoting core app improvements
* `fix/` —> Suffix denoting bugfixes
* `docs/` —> Suffix denoting documentation improvement

After implementing, the definition of done for a Pull Request is:
* Make sure that the branch `passes automated tests`
* Make sure that the branch `can be run locally`
* Make sure that the branch `has been reviewed by at least 2 team members`

When merging the branch, please `squash commits`.

### Commit strategy
Commits messages should be kept `as humanly readable as possible`.

The pattern used for commit messages:
`${action}: ${whatWasDone} (${featureOrModuleOfImpact}`

Ex.
* Added: Global VCS conventions to readme file (docs)
* Removed: Mistakenly commited signing key (android)
* Changed: Language strings for user profile page (profile)
* Changed: Implementation for the accordion component (ux)

## Layout-ing

### Best Practices
1. Keep the widget tree as flat as possible.
2. Prefer responsiveness to device-specific breakpoints.
3. Make adaptiveness intuitive to follow.
4. Prefer constraints over hard-coded pixels.
5. Be mindful of performance.

