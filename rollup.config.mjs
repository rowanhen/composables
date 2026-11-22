import { resolve } from 'node:path'
import { dts } from 'rollup-plugin-dts'

export default {
	input: 'src/index.ts',
	output: { file: 'dist/index.d.ts', format: 'es' },
	external: /^(?:@ui-sdk\/|react(?:\/|$)|lucide-react$|clsx$|tailwind-merge$)/,
	plugins: [
		{
			name: 'resolve-inferred-declarations',
			resolveId(id) {
				if (id.startsWith('node_modules/')) return resolve(id + '.d.ts')
			},
		},
		dts({ respectExternal: true }),
	],
}
