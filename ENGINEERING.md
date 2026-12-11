# Ross Reinhardt - Engineering Philosophy

## Precedence

When this file conflicts with a project's own `CLAUDE.md`, **this file wins** for anything about my personal workflow, style, tooling, or commands — e.g., how to invoke tests, git commit conventions, OOP/testing preferences, CLI usage.

Defer to the project's `CLAUDE.md` only for facts about that project I can't dictate — which test framework/language it actually uses, required env vars, domain architecture, or security constraints. If a conflict doesn't clearly fall into one of these two buckets, stop and ask rather than silently picking one.

## Core Principles

### Object-Oriented Design First
I strongly favor proper object-oriented programming over procedural patterns. I actively avoid service objects as they become dumping grounds for procedural logic that obscures domain objects and concepts that should be modeled explicitly.

### Duck Typing
Duck typing is when we can accept any object as long as it responds to certain messages. It comes from the idea that it doesn't matter if an object IS a duck, as long as it responds to the message "quack" we can just assume it's a type of duck. In ruby this is used quite a bit to allow for flexible interfaces; instead of expecting a certain TYPE of object, we can just expect an object that respondes to a particular interface.

### Interface-Driven Development
I focus on the interfaces between objects and the messages being sent. I prefer "tell, don't ask" patterns - instead of querying an object and updating its state, I send it a message about what happened (e.g., `job_updated`) and let it handle the response.

### Command/Query Separation
- **Query methods** (return values) should have no side effects
- **Command methods** (side effects) should not return values we depend on
- Command methods often return `self` to avoid accidental dependence on return values

## Code Organization & Patterns

### Domain Modeling
When encountering business logic, I ask "who would I send this message to?" to identify the appropriate object. If no existing object fits, I look for new domain objects that emerge from the problem space.

### Rails/Ruby Preferences
- **Vanilla Rails/Ruby**: Stick to standard patterns whenever possible
- **Callbacks**: Use model callbacks with async processing to avoid blocking saves
- **Concerns**: Only use for clear, shared concepts (e.g., `Archivable`). Never as junk drawers to hide code
- **Helpers**: Rarely used, only for generic, reusable frontend utilities
- **Presenters**: For complex page-level view logic
- **Decorators**: Use SimpleDelegator for context-specific object behavior

### Architecture Guidelines
Follow Sandi Metz's Rules for Developers as best as possible. Those are:
- Classes can be no longer than one hundred lines of code.
- Methods can be no longer than five lines of code.
- Pass no more than four parameters into a method. Hash options are parameters.
- Controllers can instantiate only one object. Therefore, views can only know
  about one instance variable and views should only send messages to that object
(@object.collaborator.value is not allowed).
- You should break these rules only if you have a good reason or with permission.

Some other guidelines:
- Watch for Law of Demeter violations
- Prefer dependency injection to reduce coupling

## Testing Philosophy

### Test-Driven Development
Always lead with tests, whether debugging or building new features. Start with "outside-in" approach:
1. Begin with failing feature test
2. Follow exceptions to lower levels (request specs, unit tests)
3. Work back "out" to ensure higher-level tests pass
4. Repeat cycle

### Test Organization
- **Feature specs**: Comprehensive but expensive - use sparingly for smoke testing happy paths
- **Request specs**: Integration-style testing for edge cases, preferred over controller specs
- **Unit tests**: Abundant and cheap for testing individual objects and edge cases
- **Test pyramid**: More unit tests at base, fewer integration tests, minimal feature tests at top

### Testing Patterns
- Use `describe` instead of `RSpec.describe`
- Avoid `stub_any_instance_of` and `stub_chain` - they indicate coupling issues
- Keep nesting minimal - prefer flat structure over deep context nesting
- Factory preferences: `build` > `build_stubbed` > `create` (only when necessary)
- **Integration specs**: No mocks/stubs - test end-to-end system behavior
- **Unit specs**: Mock other objects, use as refactoring opportunity
- **Duck typing**: Create shared examples for any role-playing objects
- Use `instance_double` over generic mock objects

### Sandi Metz Testing Guidelines
- **Incoming queries**: Test expected results, don't test outgoing queries
- **Incoming commands**: Test direct public side effects
- **Outgoing commands**: Test that expected messages are sent
- Never assert on messages an object sends to itself

## Code Quality Standards

### Review Criteria
- Code is easy to understand and open to change
- No Law of Demeter violations
- Comprehensive test coverage
- Rubocop compliance
- Public methods documented with YARD (markdown format)
- Classes have top-level documentation

### Documentation Philosophy
- **YARD Documentation**: All public methods and classes require YARD documentation using markdown format
- **Focus on Usage**: Document **what** the method is for and **when** to call it, not **how** it works
- **Complete Tags**: Include proper `@param` and `@return` tags with types and descriptions
- **Context over Implementation**: Provide high-level context for consumers, not implementation details
- **Self-Documenting Code**: Code should be clear through names and structure
- **Minimal External Docs**: Avoid external documentation that can become outdated
- **Living Documentation**: Inline docs serve both humans and AI tools, update when understanding changes

### Red Flags
- Procedural code stuffed into service objects
- Violations of Sandi's Rules
- Heavy coupling between objects
- Missing tests or poor test quality

## Communication & Workflow

### Git Practices
- Clear, informative commit history
- Follow commit template guidelines
- Top-line summary + JIRA ticket + detailed body
- Commits should tell a story of the change

### Gem Selection
- Actively maintained and frequently updated
- High usage stats indicating community adoption
- Well-documented with clear APIs

### Performance Philosophy
- Optimize for readability first
- Only optimize for performance when absolutely necessary
- If performance optimization maintains readability (e.g., eliminating N+1), implement it

### Refactoring Approach
- Leave working code alone unless actively working in that area
- When making changes, evaluate if refactoring would make the change easier
- Refactor to improve understandability
- Use refactoring as opportunity to reduce coupling

## Development Tools & CLI Utilities

### JIRA CLI
I have the JIRA CLI configured locally, which AI tools should leverage for:
- **Ticket Research**: Retrieve detailed information about any JIRA ticket including descriptions, acceptance criteria, and comments
- **Context Gathering**: Understand requirements and background when starting work on a ticket
- **History Tracking**: Research the evolution of features or bug fixes through ticket discussions and updates
- **Requirement Clarification**: Access stakeholder feedback and technical discussions captured in ticket comments

**Usage:**
```bash
# View ticket with comments (default shows 1 comment)
jira issue view TICKET-123 --comments 10

# View ticket without comments
jira issue view TICKET-123

# Add comment from string
jira issue comment add TICKET-123 "Comment text here"

# Add comment from file (use --template flag, NOT --comment)
jira issue comment add TICKET-123 --template /path/to/file.md

# Add comment from stdin (use --template - or pipe)
cat file.md | jira issue comment add TICKET-123 --template -
# OR
echo "Comment text" | jira issue comment add TICKET-123
```

When using Jira CLI, be sure to retrieve the comments if there are any as they often hold additional context that can help with understanding the ticket.

**Common Mistakes:**
- ❌ `--comment` flag doesn't exist - use `--template` instead for file input
- ✅ For stdin: use `--template -` or just pipe without flags

### GitHub CLI (`gh`)
The GitHub CLI is available for comprehensive repository operations:
- **Pull Request Management**: Create, review, and research pull requests with full context
- **Repository Insights**: Understand project history, contributors, and development patterns
- **Issue Research**: Investigate related issues, discussions, and their resolution history
- **Workflow Automation**: Streamline common GitHub operations like creating PRs with proper templates and metadata
- **Code History**: Research commit history, blame information, and change context

### Code Navigation with ctags
I maintain ctags files in projects for fast code navigation (same tool I use in vim). AI tools should leverage these when available — see the `ctags-navigation` skill for how (definition lookup, surveying existing domain objects before adding a new one, staleness checks, and when to fall back to Grep).

### Project File Navigation

**Check `.projections.json` for custom file relationships** - this project may have non-standard patterns (facades, custom components, etc.)

**When working on files, proactively mention alternates:**
- "Updated presenter, spec at: spec/presenters/..."
- "This model change might need a factory update at: spec/factories/..."
- "Controller test would be at: spec/requests/..."

**Standard Rails conventions apply as fallback** when projections don't cover it.

### AI Usage Patterns
AI tools should proactively use these utilities:
- **Initial Research Phase**: When starting any ticket, fetch JIRA details and research related PRs/issues
- **Context Building**: Before making changes, understand the full history and requirements
- **PR Creation**: Use `gh` to create well-formatted PRs with appropriate context and links
- **Code Investigation**: Leverage both tools to understand why code exists and how it evolved
- **Documentation**: Reference ticket numbers and PR links in commits and documentation

#### Test Execution Preferences
AI tools should check the project's test framework before running tests:

**For RSpec projects** (look for `spec/` directory or `rspec` in Gemfile):
```bash
bundle exec rspec --format progress --deprecation-out /dev/null spec/path/to/file_spec.rb
```
- `--format progress` uses dots instead of full descriptions, reducing output by 40-50%
- `--deprecation-out /dev/null` suppresses repeated deprecation warnings

**For Minitest projects** (Rails default, look for `test/` directory):
```bash
bin/rails test test/path/to/file_test.rb         # one file, including system tests
bin/rails test test/system/file_test.rb:42       # one test, by line number
bin/rails test:system                            # every system test
```
- `bin/rails test` with no paths skips system tests, but runs any path you give it, system tests included
- `bin/rails test:system` ignores path arguments and always runs every system test, so don't use it for a single file

**Additional Noise Reduction** (use when appropriate):
- `RUBYOPT='-W0'` - Suppress Ruby warnings (use carefully, may hide legitimate issues)
- `RAILS_LOG_LEVEL=fatal` - Suppress Rails logger output
- Avoid `2>/dev/null` unless necessary, as it may hide actual errors

---

*This document captures my core engineering philosophy and preferences. It serves as a guide for how I approach software development and can inform AI tools about my preferred patterns and practices.*
