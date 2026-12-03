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
    public string $saleAccessPolicy = 'creator';

    /** null (default server) | 'READ COMMITTED' | 'REPEATABLE READ'.
     *  Cek dulu: SELECT @@binlog_format, @@transaction_isolation;
     *  READ COMMITTED mensyaratkan binlog_format = ROW. */
    public ?string $isolationLevel = null;

    public int $maxActiveReservations = 20;
    public int $reservationTtlHours = 24;
    public int $syncRequestRetentionDays = 30;
    /** unit = hanya data unit aktif; memberships = semua unit yang diikuti user di organisasi aktif. */
    public string $readScope = 'unit';

    /** Transisi: batch tanpa organization_unit_id masih boleh dijual.
     *  Matikan (false) setelah modul penerimaan barang mengisi unit pada batch baru. */
    public bool $allowUnassignedStock = true;

    /** Batas diskon per item dan per transaksi (persen). 100 = tidak dibatasi. */
    public float $maxItemDiscountPercent = 100.0;
    public float $maxHeaderDiscountPercent = 100.0;

    /** 'client' = percaya tax_amount klien (perilaku lama), 'server' = hitung di server. */
    public string $taxMode = 'client';
    public float $taxRatePercent = 0.0;

    /** 0 = tanggal penjualan wajib hari ini (perilaku lama). >0 = toleransi jam ke belakang (sync offline). */
    public int $saleDateMaxAgeHours = 0;
}
