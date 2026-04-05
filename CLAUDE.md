# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

UIGen is an AI-powered React component generator that creates React components from natural language descriptions. It features a live preview, code editor, and virtual file system.

## Development Commands

```bash
# Initial setup (install deps, generate Prisma client, run migrations)
npm run setup

# Start development server (with Turbopack)
npm run dev

# Run tests
npm run test

# Lint code
npm run lint

# Build for production
npm run build

# Reset database (WARNING: deletes all data)
npm run db:reset

# Generate Prisma client after schema changes
npx prisma generate

# Create new database migration
npx prisma migrate dev --name <migration_name>
```

## Architecture

### Virtual File System

The core of UIGen is `VirtualFileSystem` (src/lib/file-system.ts), which manages generated React components in memory. No files are written to disk during component generation.

- All generated projects start with an `/App.jsx` file as the entry point
- Components use `@/` import alias for local imports (e.g., `@/components/Button`)
- The VFS is serialized/deserialized for persistence in the database

### AI Integration

The AI agent (`src/app/api/chat/route.ts`) uses the Vercel AI SDK with two tools:
- **str_replace_editor** (`src/lib/tools/str-replace.ts`) - Create/edit files using string replacement
- **file_manager** (`src/lib/tools/file-manager.ts`) - List/read/delete files

When `ANTHROPIC_API_KEY` is not set, a `MockLanguageModel` (`src/lib/provider.ts`) generates static components instead of using Claude.

### Component Generation Flow

1. User sends chat message → `POST /api/chat`
2. System prompt (`src/lib/prompts/generation.tsx`) instructs the AI on React/Tailwind conventions
3. AI uses tools to create/modify files in VFS
4. VFS state is serialized and saved to database (if authenticated)
5. Frontend renders preview by transpiling JSX with Babel and executing in iframe

### Preview System

The `PreviewFrame` component (`src/components/preview/PreviewFrame.tsx`) renders generated components:
- Uses Babel standalone to transpile JSX → JavaScript
- Executes transformed code in an iframe with Tailwind CSS
- Handles module resolution via custom import handler
- Hot reloads when VFS changes

### Database Schema

```prisma
User {
  id, email, password (bcrypt hashed)
  projects[] → Project
}

Project {
  id, name, userId (nullable for anonymous)
  messages (JSON) - chat history
  data (JSON) - serialized VFS state
}
```

Anonymous users can create projects that exist in browser state only. Authenticated users get persistent projects.

### Authentication

Authentication is optional and handled via:
- JWT tokens (src/lib/auth.ts) using the `jose` library
- Bcrypt for password hashing
- Session stored in HTTP-only cookies
- Anonymous work tracker (`src/lib/anon-work-tracker.ts`) for unauthenticated users

## Project Structure

```
src/
├── actions/           # Server actions (create/get projects)
├── app/              # Next.js App Router pages and API routes
│   ├── api/chat/    # AI chat endpoint
│   └── [projectId]/ # Project-specific pages
├── components/
│   ├── auth/        # Sign in/up forms and dialogs
│   ├── chat/        # Chat interface and message components
│   ├── editor/      # Monaco code editor and file tree
│   ├── preview/     # Component preview frame
│   └── ui/          # Reusable UI components (shadcn/ui)
├── hooks/           # Custom React hooks (use-auth)
└── lib/
    ├── contexts/    # React contexts for app state
    ├── prompts/     # AI system prompts
    ├── tools/       # AI SDK tools (str_replace, file_manager)
    ├── transform/   # Code transformation utilities
    ├── file-system.ts   # Virtual file system implementation
    ├── provider.ts      # AI model provider (Anthropic + Mock)
    └── auth.ts          # Authentication utilities
```

## Important Conventions

### Generated Components

- All projects must have `/App.jsx` as the root component
- Use Tailwind CSS for styling (never inline styles)
- No HTML files are created (App.jsx is the entry point)
- Use function components with hooks (not class components)
- Components should export default

### Testing

Tests use Vitest with React Testing Library:
- Component tests in `__tests__` directories adjacent to components
- Test files use `.test.tsx` or `.test.ts` extension
- Run specific test: `npm run test -- <test-file-name>`

### Environment Variables

Only one environment variable is used:
- `ANTHROPIC_API_KEY` (optional) - If not set, mock provider is used

## Key Dependencies

- **@ai-sdk/anthropic** - Anthropic Claude integration
- **ai** (Vercel AI SDK) - Streaming AI responses with tool calling
- **@monaco-editor/react** - Code editor
- **@babel/standalone** - Client-side JSX transpilation for preview
- **@prisma/client** - Database ORM
- **jose** - JWT authentication
- **react-resizable-panels** - Split pane UI for editor/preview

## Notes

- The app uses Node.js compatibility shim (`node-compat.cjs`) for polyfills
- Turbopack is enabled in dev mode for faster builds
- Prisma client is generated to `src/generated/prisma` (custom output path)
- The `maxDuration` is set to 120s on the chat API route for longer generations
