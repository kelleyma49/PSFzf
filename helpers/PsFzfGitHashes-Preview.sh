set -e
hash=$1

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
echo $hash | grep -o "[a-f0-9]\{7,\}"  -m 1  | head -1 | xargs git show ${args:+$args} | eval "$pager"
popd > /dev/null
