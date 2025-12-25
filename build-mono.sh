set -e

GITHUB_BASE="https://github.com/phearak2003"

PARENT_REPO="spring-monorepo-parent"
COMMON_REPO="common"

# Microservices
SERVICES=(
  "auth-service"
  "user-service"
)

mkdir -p services

clone_repo() {
  local repo=$1
  local target_dir=$2

  if [ -d "$target_dir/.git" ]; then
    echo "$repo already exists, skipping..."
  else
    echo "Cloning $repo..."
    git clone "$GITHUB_BASE/$repo.git" "$target_dir"
  fi
}

echo "Cloning parent and common repositories..."

clone_repo "$PARENT_REPO" "$PARENT_REPO"
clone_repo "$COMMON_REPO" "$COMMON_REPO"

echo "Cloning microservices..."

for service in "${SERVICES[@]}"; do
  clone_repo "$service" "services/$service"
done

echo "All repositories cloned successfully."
