<?php

declare(strict_types=1);

namespace Fixtures\Valid;

use DateTimeImmutable;
use RuntimeException;

use function array_map;
use function count;

final readonly class OrderService
{
    public function __construct(private DateTimeImmutable $createdAt, private Status $status)
    {
    }

    /**
     * @param list<string> $items
     * @return array{
     *     count: int,
     *     items: list<string>,
     * }
     */
    public function summarize(array $items): array
    {
        if ($this->status === Status::Inactive) {
            throw new RuntimeException('Inactive order.');
        }

        return [
            'count' => count($items),
            'items' => array_map(static fn (string $item): string => $item, $items),
        ];
    }

    public function label(?string $name): string
    {
        return $name ?: $this->createdAt->format('Y-m-d');
    }
}
