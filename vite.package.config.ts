import { defineConfig } from 'vite'

export default defineConfig({
	build: {
		lib: { entry: 'src/index.ts', formats: ['es'], fileName: () => 'index.js' },
		emptyOutDir: false,
		rolldownOptions: {
			external: (id) => !id.startsWith('.') && !id.startsWith('/'),
			output: { banner: '"use client";' },
		},
	},
})
