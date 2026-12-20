<?php

declare(strict_types=1);

namespace Fixtures\Invalid;

final class ReadonlyCandidate
{
    public function __construct(private readonly string $name)
    {
    }

    public function name(): string
    {
        return $this->name;
    }
}
