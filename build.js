// Create the finished page in the dist folder.
import { mkdirSync, writeFileSync } from 'node:fs';
import { page } from './src/page.js';

mkdirSync('dist', { recursive: true });
writeFileSync('dist/index.html', page(process.env.BUILD_NUMBER || 'local'));
console.log('Built dist/index.html');
