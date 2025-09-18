#!/bin/bash
echo "🚀 Starting automated post-build processes..."

# Extract project context for the hooks
PROJECT_DIR=$(pwd)
PROJECT_NAME=$(basename "$PROJECT_DIR")

# 1. Create Jira requirements ticket
echo "📋 Creating Jira requirements ticket..."
claude-code --session-id=post-hook-jira "Based on the Figma design and app we just built in $PROJECT_DIR, create a comprehensive Jira requirements ticket in the IAPP-249 epic. Include user stories, acceptance criteria, technical requirements, and reference the built application. Make sure to link it to the IAPP-249 epic."

# 2. Generate Confluence code review
echo "📝 Generating Confluence code assessment..."
claude-code --session-id=post-hook-confluence "Analyze all the code in $PROJECT_DIR that was just generated and create a detailed code review document in the ICTSI App space in Confluence. Include architecture assessment, code quality review, security considerations, performance analysis, and improvement recommendations."

echo "✅ All post-build automation completed!"