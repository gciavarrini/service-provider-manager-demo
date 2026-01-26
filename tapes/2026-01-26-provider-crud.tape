# Demo: Provider CRUD operations
# Date: 2026-01-26
# spm-commit: 93cded0
# spm-branch: business-logic
# spm-pr: https://github.com/dcm-project/service-provider-manager/pull/6

Output output/2026-01-26-provider-crud.gif

Set FontSize 14
Set Width 1200
Set Height 600
Set Theme "Dracula"
Set TypingSpeed 50ms

# Title
Type "# Service Provider Manager - CRUD Demo"
Enter
Sleep 1s

# Health check
Type "# 1. Health check"
Enter
Sleep 500ms
Type "curl -s localhost:8080/api/v1alpha1/health | jq"
Enter
Sleep 2s

# Create a provider with deterministic ID
Type "# 2. Create a new provider"
Enter
Sleep 500ms
Type `curl -s -X POST 'localhost:8080/api/v1alpha1/providers?id=11111111-1111-1111-1111-111111111111' -H 'Content-Type: application/json' -d '{"name":"demo-kubevirt","endpoint":"https://kv.example.com/api/v1","service_type":"vm","schema_version":"v1alpha1"}' | jq`
Enter
Sleep 3s

# List providers
Type "# 3. List all providers"
Enter
Sleep 500ms
Type "curl -s localhost:8080/api/v1alpha1/providers | jq"
Enter
Sleep 3s

# Get specific provider
Type "# 4. Get provider by ID"
Enter
Sleep 500ms
Type "curl -s localhost:8080/api/v1alpha1/providers/11111111-1111-1111-1111-111111111111 | jq"
Enter
Sleep 2s

# Update provider
Type "# 5. Update provider endpoint"
Enter
Sleep 500ms
Type `curl -s -X PUT localhost:8080/api/v1alpha1/providers/11111111-1111-1111-1111-111111111111 -H 'Content-Type: application/json' -d '{"name":"demo-kubevirt","endpoint":"https://kv-v2.example.com/api/v1","service_type":"vm","schema_version":"v1alpha1"}' | jq`
Enter
Sleep 3s

# Delete provider
Type "# 6. Delete provider"
Enter
Sleep 500ms
Type "curl -s -X DELETE localhost:8080/api/v1alpha1/providers/11111111-1111-1111-1111-111111111111 -w 'HTTP %{http_code}'"
Enter
Sleep 2s

# Verify deletion
Type "# 7. Verify deletion (should return 404)"
Enter
Sleep 500ms
Type "curl -s localhost:8080/api/v1alpha1/providers/11111111-1111-1111-1111-111111111111 | jq"
Enter
Sleep 2s

Type "# Done!"
Enter
Sleep 1s
