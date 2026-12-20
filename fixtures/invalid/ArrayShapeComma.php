<?php

declare(strict_types=1);

namespace Fixtures\Invalid;

final readonly class ArrayShapeComma
{
    /**
     * @return array{
     *     name: string,
     *     age: int
     * }
     */
    public function data(): array
    {
        return ['name' => 'John', 'age' => 30];
    }
}
