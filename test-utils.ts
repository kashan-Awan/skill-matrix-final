import { cn } from './lib/utils';

console.log('Testing cn function:');
console.log('Result 1 (simple):', cn('bg-red-500', 'text-white'));
console.log('Result 2 (conditional):', cn('bg-red-500', false && 'text-white', 'p-4'));
console.log('Result 3 (merging):', cn('px-2 py-1', 'p-4'));
