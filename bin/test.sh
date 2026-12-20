#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

phpcs=vendor/bin/phpcs
failed=0

echo "== phpcs.xsd matches the installed phpcs schema"
if diff -q phpcs.xsd vendor/squizlabs/php_codesniffer/phpcs.xsd > /dev/null; then
    echo "ok   phpcs.xsd"
else
    echo "phpcs.xsd differs, refresh it: cp vendor/squizlabs/php_codesniffer/phpcs.xsd phpcs.xsd" >&2
    failed=1
fi

echo "== Ruleset matches the phpcs schema"
for ruleset in base.phpcs.xml fixtures/phpcs.xml; do
    php -r '
        libxml_use_internal_errors(true);
        $dom = new DOMDocument();
        $dom->load($argv[1]);
        if (!$dom->schemaValidate("vendor/squizlabs/php_codesniffer/phpcs.xsd")) {
            foreach (libxml_get_errors() as $error) {
                fwrite(STDERR, sprintf("%s:%d %s", $argv[1], $error->line, $error->message));
            }
            exit(1);
        }
    ' "$ruleset"
    echo "ok   $ruleset"
done

echo "== Ruleset loads"
$phpcs --standard=base.phpcs.xml -e > /dev/null
echo "ok   base.phpcs.xml"

echo "== Valid fixtures have no errors or warnings"
if $phpcs --standard=fixtures/phpcs.xml -q --runtime-set ignore_warnings_on_exit 0 -s --no-colors fixtures/valid; then
    echo "ok   fixtures/valid"
else
    failed=1
fi

echo "== Invalid fixtures report exactly the expected sniffs"
for file in fixtures/invalid/*.php; do
    expected="${file%.php}.expected"
    json=$($phpcs --standard=fixtures/phpcs.xml -q --report=json "$file" || true)
    actual=$(php -r '
        $report = json_decode(stream_get_contents(STDIN), true, 512, JSON_THROW_ON_ERROR);
        foreach ($report["files"] as $result) {
            foreach ($result["messages"] as $message) {
                echo $message["source"], PHP_EOL;
            }
        }
    ' <<< "$json" | sort -u)
    if diff -u --label "$expected" --label "actual" "$expected" <(printf '%s\n' "$actual"); then
        echo "ok   $file"
    else
        failed=1
    fi
done

exit "$failed"
