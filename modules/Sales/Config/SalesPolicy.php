<?php

declare(strict_types=1);

namespace Modules\Sales\Config;

use CodeIgniter\Config\BaseConfig;

class SalesPolicy extends BaseConfig
{
    /** off | warn | enforce. Production wajib enforce. */
    public string $priceMode = 'enforce';
    public float $priceTolerance = 0.005;

    /** any = perilaku sekarang; creator = hanya pembuat transaksi. */
    public string $saleAccessPolicy = 'any';

    /** null (default server) | 'READ COMMITTED' | 'REPEATABLE READ'.
     *  Cek dulu: SELECT @@binlog_format, @@transaction_isolation;
     *  READ COMMITTED mensyaratkan binlog_format = ROW. */
    public ?string $isolationLevel = null;

    public int $maxActiveReservations = 20;
    public int $reservationTtlHours = 24;
    public int $syncRequestRetentionDays = 30;
}
