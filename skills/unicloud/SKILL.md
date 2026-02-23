---
name: unicloud
description: uniCloud serverless cloud service platform. Use for cloud functions, cloud database, cloud storage, uni-id user system, and serverless backend development.
---

# Unicloud Skill

Comprehensive assistance with unicloud development, generated from official documentation.

## When to Use This Skill

This skill should be triggered when:
- Working with unicloud
- Asking about unicloud features or APIs
- Implementing unicloud solutions
- Debugging unicloud code
- Learning unicloud best practices

## Quick Reference

### Common Patterns

*Quick reference patterns will be added as you use the skill.*

### Example Code Patterns

**Example 1** (js):
```js
const uniSecCheck = new UniSecCheck({
	provider: 'mp-weixin',
	requestId: this.getUniCloudRequestId(), // 云函数内则写 context.requestId 云对象内则写 this.getUniCloudRequestId()
  // appId: '__UNI__XXX'
});
```

**Example 2** (js):
```js
const uniSecCheck = new UniSecCheck({
	provider: 'mp-weixin',
	requestId: this.getUniCloudRequestId(), // 云函数内则写 context.requestId 云对象内则写 this.getUniCloudRequestId()
  // appId: '__UNI__XXX'
});
```

**Example 3** (json):
```json
{"name":"张三","tel":"13900000000"}
{"name":"李四","tel":"13911111111"}
```

**Example 4** (json):
```json
{"name":"张三","tel":"13900000000"}
{"name":"李四","tel":"13911111111"}
```

**Example 5** (js):
```js
const auth = uniCloud.customAuth()
```

## Reference Files

This skill includes comprehensive documentation in `references/`:

- **admin.md** - Admin documentation
- **ai.md** - Ai documentation
- **api.md** - Api documentation
- **cloud_database.md** - Cloud Database documentation
- **cloud_functions.md** - Cloud Functions documentation
- **cloud_storage.md** - Cloud Storage documentation
- **getting_started.md** - Getting Started documentation
- **other.md** - Other documentation
- **pay.md** - Pay documentation
- **services.md** - Services documentation
- **uni_id.md** - Uni Id documentation

Use `view` to read specific reference files when detailed information is needed.

## Working with This Skill

### For Beginners
Start with the getting_started or tutorials reference files for foundational concepts.

### For Specific Features
Use the appropriate category reference file (api, guides, etc.) for detailed information.

### For Code Examples
The quick reference section above contains common patterns extracted from the official docs.

## Resources

### references/
Organized documentation extracted from official sources. These files contain:
- Detailed explanations
- Code examples with language annotations
- Links to original documentation
- Table of contents for quick navigation

### scripts/
Add helper scripts here for common automation tasks.

### assets/
Add templates, boilerplate, or example projects here.

## Notes

- This skill was automatically generated from official documentation
- Reference files preserve the structure and examples from source docs
- Code examples include language detection for better syntax highlighting
- Quick reference patterns are extracted from common usage examples in the docs

## Updating

To refresh this skill with updated documentation:
1. Re-run the scraper with the same configuration
2. The skill will be rebuilt with the latest information
