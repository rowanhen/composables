# @leitware/composables

Install the component library in a React 19 app.

```sh
npm install @leitware/composables
```

Import the stylesheet once in your app entry point. It includes the default preset and the component styles.

```tsx
import '@leitware/composables/styles.css'
import { Button } from '@leitware/composables'

export function SaveButton() {
	return <Button type="submit">Save</Button>
}
```
