<?php

declare(strict_types=1);

namespace Modules\Inventory\Models;

use Modules\Master\Models\MasterModel;

class StockMovementModel extends MasterModel
{
    protected $table = 'stock_movements';

    protected $allowedFields = [
        'product_id',
        'organization_id',
        'organization_unit_id',
        'batch_id',
        'movement_date',
        'movement_type',
        'reference_type',
        'reference_id',
        'quantity_in',
        'quantity_out',
        'unit_cost',
        'notes',
        'created_by',
    ];

    protected $useTimestamps = false;

    protected $createdField = 'created_at';

    protected $updatedField = '';
}
