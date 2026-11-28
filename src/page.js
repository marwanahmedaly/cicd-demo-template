import { message } from './message.js';

export function page(version) {
  return `<!doctype html>
<html lang="en">
  <meta charset="utf-8">
  <title>CI/CD Demo</title>
  <h1>${message}</h1>
  <p>Version: ${version}</p>
</html>
`;
}
