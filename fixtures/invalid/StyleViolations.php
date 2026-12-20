<?php

declare(strict_types=1);

namespace Fixtures\Invalid;

use function sprintf;

final class StyleViolations
{
    private string $name;

    public function __construct(string $name)
    {
        $this->name = $name;
    }

    public function isJohn(): bool
    {
        return 'John' === $this->name;
    }

    public function greet(string $greeting, string $suffix): string
    {
        return sprintf(
            '%s %s%s',
            $greeting,
            $this->name,
            $suffix
        );
    }
}
