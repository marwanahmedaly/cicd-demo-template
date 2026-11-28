import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import { page } from '../src/page.js';

describe('web page', () => {
  test('says Hello', () => {
    assert.match(page('1'), /<h1>Hello/);
  });

  test('shows the version', () => {
    assert.match(page('7'), /Version: 7</);
  });
});
