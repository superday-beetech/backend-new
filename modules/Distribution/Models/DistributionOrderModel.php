<?php

declare(strict_types=1);

namespace Modules\Distribution\Models;

use Modules\Master\Models\MasterModel;

class DistributionOrderModel extends MasterModel
{
    protected $table = 'distribution_orders';

    protected $allowedFields = [
        'organization_id',
        'organization_unit_id',
        'order_number',
        'customer_id',
        'order_date',
        'requested_delivery_date',
        'status',
        'subtotal',
        'discount_amount',
        'tax_amount',
        'total_amount',
        'notes',
        'created_by',
        'updated_by',
    ];

    protected $useTimestamps = true;
}
