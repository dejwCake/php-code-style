<?php

declare(strict_types=1);

namespace Fixtures\Valid;

enum Status: string
{
    case Active = 'active';
    case Inactive = 'inactive';
}
