set -e
file=$1

if [[ -n $3 ]]; then
    args=$2
    dir="${3//\\//}"
else
    args=""
    dir="${2//\\//}"
fi

# An optional pager (e.g. delta) gets the preview width, which a non-interactive shell does not keep in COLUMNS
pager="${PSFZF_GIT_PAGER:-cat}"
export COLUMNS="${FZF_PREVIEW_COLUMNS:-$COLUMNS}"

pushd . > /dev/null
cd "$dir"
if [ ! -e "$file" ]; then
    echo "$file deleted"
elif git ls-files --error-unmatch "$1" > /dev/null 2>&1; then
    git diff --no-ext-diff ${args:+$args} HEAD -- $file | head -500 | eval "$pager"
else
    echo "$file added"
fi
popd > /dev/null
