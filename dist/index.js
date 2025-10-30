#!/usr/bin/env node
import { readFileSync } from 'fs';
import { join, dirname } from 'path';
import { fileURLToPath } from 'url';
import chalk from 'chalk';
const __filename = fileURLToPath(import.meta.url);
const __dirname = dirname(__filename);
const printAsciiArt = () => {
    try {
        const art = readFileSync(join(__dirname, 'ascii-art.txt'), 'utf8');
        console.log(chalk.cyanBright(art));
    }
    catch (err) {
        console.error('Error: Could not load ASCII art file.');
        process.exit(1);
    }
};
printAsciiArt();
