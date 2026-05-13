# Logstash Integration Test Plugin

> [!CAUTION]
> This plugin exists solely for testing the publisher, version-bump, and changelog
> workflows. **Do not use it in production pipelines.**

A minimal Logstash integration plugin bundle used exclusively for testing:

- Plugin publishing via the [publisher](https://github.com/logstash-plugins/publisher) workflow
- Version bump process
- Changelog entry requirements
- Multi-branch strategy (`main`, `8.x`, `9.x`)

## Bundled Plugins

| Plugin | Type | Description |
|--------|------|-------------|
| `logstash-filter-test` | filter | Tags every event with a configurable string |
| `logstash-output-test` | output | Logs every received event with a configurable prefix |

## Branch Strategy

| Branch | Target Logstash | Gem Version |
|--------|----------------|-------------|
| `main` | Latest / unreleased | `1.0.0` |
| `9.x`  | Logstash 9.x    | `0.9.0` |
| `8.x`  | Logstash 8.x    | `0.8.0` |

## Plugin Configuration

```
filter {
  test {
    tag => "my_tag"   # default: "test"
  }
}

output {
  test {
    prefix => "[my-output]"   # default: "[test-output]"
  }
}
```

## Publishing

Publishing is done via the [logstash-plugins/publisher](https://github.com/logstash-plugins/publisher) GitHub Actions workflow.

Before triggering a publish:
1. Bump `s.version` in `logstash-integration-test.gemspec`
2. Add a matching `## <version>` entry at the top of `CHANGELOG.md` with at least one bullet
3. Merge to the target branch
4. Run the **Plugin Publish** workflow, entering `logstash-integration-test` as the plugin name

## Local Testing

```bash
bundle install
bundle exec rspec spec/
```
