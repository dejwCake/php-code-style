<?php

declare(strict_types=1);

namespace Fixtures\Invalid;

use RuntimeException;
use DateTimeImmutable;
use Throwable;

final readonly class ImportsAndUses
{
    public function now(): DateTimeImmutable
    {
        throw new RuntimeException('Not implemented.');
    }
}
