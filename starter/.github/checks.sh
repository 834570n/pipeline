# What must pass before a change goes live: one command per line. The pipeline runs this file, and so do we before
# pushing: bash -ex .github/checks.sh
npm test
npm run build
