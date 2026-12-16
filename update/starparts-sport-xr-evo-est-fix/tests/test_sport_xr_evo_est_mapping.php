<?php
declare(strict_types=1);

// Focused regression test for the SPORT XR EVO regular/EST collision.
// The input records mirror the SAP product rows in the supplied AIStarparts dump.
function tokensEqual(array $left, array $right): bool {
    $left = array_map('strval', $left);
    $right = array_map('strval', $right);
    sort($left, SORT_STRING);
    sort($right, SORT_STRING);
    return $left !== [] && $left === $right;
}
function fdrTokens(string $value): array {
    $value = strtoupper(trim($value));
    $value = preg_replace('/(?<![A-Z0-9])SPORTXREVO(?![A-Z0-9])/', 'SPORT XR EVO', $value) ?? $value;
    $value = preg_replace('/[^A-Z0-9]+/', ' ', $value) ?? $value;
    $stop = array_fill_keys(['FDR','SPORT','MCTR','TL','TT','TLR','TLRP','TTR','TTRP'], true);
    $out = [];
    foreach (explode(' ', trim($value)) as $token) {
        if ($token !== '' && !isset($stop[$token])) $out[$token] = true;
    }
    return array_keys($out);
}
$siteTokens = fdrTokens('Sport XR Evo');
if (!tokensEqual($siteTokens, ['XR','EVO'])) throw new RuntimeException('Parent product token mismatch.');
$rows = [
    ['code'=>'N33456','name'=>'MCTR 80/80-14 SPORT XR EVO','pattern'=>'SPORTXREVO','size'=>'80/80-14','type'=>'TL','sub'=>'BL REG'],
    ['code'=>'N45456','name'=>'MCTR 80/80-14 SPORT XR EVO EST','pattern'=>'SPORTXREVO','size'=>'80/80-14','type'=>'TL','sub'=>'BL REG'],
    ['code'=>'N34456','name'=>'MCTR 90/80-14 SPORT XR EVO','pattern'=>'SPORTXREVO','size'=>'90/80-14','type'=>'TL','sub'=>'BL REG'],
    ['code'=>'N46456','name'=>'MCTR 90/80-14 SPORT XR EVO EST','pattern'=>'SPORTXREVO','size'=>'90/80-14','type'=>'TL','sub'=>'BL REG'],
];
$groups = [];
foreach ($rows as $row) {
    if (!tokensEqual($siteTokens, fdrTokens($row['pattern']))) continue;
    $edition = preg_match('/\bEST\b/i', $row['name']) === 1 ? 'EST' : '';
    $groups[$row['size']][$row['type']][$edition][] = $row;
}
$mapped = [];
foreach ($groups as $size => $typeGroups) {
    foreach ($typeGroups as $type => $editionGroups) {
        foreach ($editionGroups as $edition => $candidates) {
            if (count($candidates) !== 1) throw new RuntimeException('Unexpected ambiguous candidate group.');
            $label = $size . ($edition === 'EST' ? ' EST' : '');
            $mapped[$label] = $candidates[0]['code'];
        }
    }
}
$expected = [
    '80/80-14'=>'N33456',
    '80/80-14 EST'=>'N45456',
    '90/80-14'=>'N34456',
    '90/80-14 EST'=>'N46456',
];
if ($mapped !== $expected) {
    throw new RuntimeException('Mapping mismatch: ' . json_encode($mapped));
}
// Guard: two duplicate regular candidates in the same edition still remain ambiguous.
$duplicate = [$rows[0], ['code'=>'N33457','name'=>'MCTR 80/80-14 SPORT XR EVO TL B','pattern'=>'SPORTXREVO','size'=>'80/80-14','type'=>'TL','sub'=>'BL REG']];
$regularGroup = [];
foreach ($duplicate as $row) {
    $edition = preg_match('/\bEST\b/i', $row['name']) === 1 ? 'EST' : '';
    $regularGroup[$edition][] = $row;
}
if (count($regularGroup[''] ?? []) !== 2) throw new RuntimeException('Same-edition ambiguity guard failed.');
echo "PASS: regular + EST SPORT XR EVO variants map to four distinct labels.\n";
echo "PASS: duplicate candidates within the same edition remain ambiguous.\n";
