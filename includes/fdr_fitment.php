<?php
declare(strict_types=1);

/** Read-only fitment index sourced from the bundled FDR motorcycle recommendation guide. */
function spm_fdr_recommendation_data(): array
{
    static $data = null;
    if (is_array($data)) return $data;
    $path = dirname(__DIR__) . '/data/fdr_motorcycle_recommendations.json';
    $decoded = json_decode(is_readable($path) ? (string)file_get_contents($path) : '', true);
    $data = is_array($decoded) ? $decoded : ['vehicles' => [], 'series' => []];
    return $data;
}

function spm_fdr_fitment_normalize(string $value): string
{
    return (string)(preg_replace('/[^A-Z0-9]+/u', '', strtoupper(trim($value))) ?? '');
}

function spm_fdr_recommendation_vehicles(): array
{
    $rows = spm_fdr_recommendation_data()['vehicles'] ?? [];
    return is_array($rows) ? array_values(array_filter($rows, 'is_array')) : [];
}

/**
 * Returns motorcycles whose FDR guide recommendation mentions this product series.
 * Category labels are retained so the page can explain the intended riding purpose.
 */
function spm_fdr_fitment_for_product_name(string $productName): array
{
    $needle = spm_fdr_fitment_normalize($productName);
    if ($needle === '') return [];
    $purposeLabels = [
        'function' => 'Harian',
        'lifestyle' => 'Touring & gaya',
        'competition' => 'Sport & kompetisi',
    ];
    $matches = [];
    foreach (spm_fdr_recommendation_vehicles() as $vehicle) {
        $recommendations = is_array($vehicle['recommendations'] ?? null) ? $vehicle['recommendations'] : [];
        $purposes = [];
        foreach ($recommendations as $key => $seriesNames) {
            if (!is_array($seriesNames)) continue;
            foreach ($seriesNames as $seriesName) {
                if (spm_fdr_fitment_normalize((string)$seriesName) === $needle) {
                    $purposes[] = $purposeLabels[(string)$key] ?? (string)$key;
                    break;
                }
            }
        }
        if (!$purposes) continue;
        $sizes = array_values(array_filter(array_map('strval', (array)($vehicle['standard_sizes'] ?? []))));
        $positionsConfirmed = !empty($vehicle['fitment_positions_confirmed']) && count($sizes) >= 2;
        $matches[] = [
            'make' => trim((string)($vehicle['make'] ?? '')),
            'model' => trim((string)($vehicle['model'] ?? '')),
            'vehicle_id' => trim((string)($vehicle['id'] ?? '')),
            'sizes' => $sizes,
            'positions_confirmed' => $positionsConfirmed,
            'position_labels' => $positionsConfirmed ? array_values((array)($vehicle['position_labels'] ?? ['Ban depan', 'Ban belakang'])) : [],
            'purposes' => array_values(array_unique($purposes)),
        ];
    }
    usort($matches, static fn(array $a, array $b): int => strnatcasecmp($a['make'] . ' ' . $a['model'], $b['make'] . ' ' . $b['model']));
    return $matches;
}
