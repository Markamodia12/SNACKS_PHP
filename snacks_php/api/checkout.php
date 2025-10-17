<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Headers: Content-Type');

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

function respond($payload, $status = 200) {
    http_response_code($status);
    echo json_encode($payload);
    exit;
}

$raw = file_get_contents('php://input');
$data = json_decode($raw, true);

if (!is_array($data)) {
    respond(['success' => false, 'error' => 'Invalid JSON body.'], 400);
}

$prices = [
    'ri_chee' => 10.0,
    'nooda_crunch' => 3.0,
    'nissin_choco_wafer' => 5.0,
];

$item = isset($data['item']) ? trim((string)$data['item']) : '';
$cash = isset($data['cash']) ? (float)$data['cash'] : null;
$quantity = isset($data['quantity']) ? (int)$data['quantity'] : null;

if ($item === '' || $cash === null || $quantity === null || $quantity <= 0) {
    respond(['success' => false, 'error' => 'Missing or invalid fields. Provide item, cash, and quantity.'], 400);
}

if (!array_key_exists($item, $prices)) {
    respond(['success' => false, 'error' => 'Insufficient funds'], 400);
}

$pricePer = (float)$prices[$item];
$total = $pricePer * $quantity;

if (!is_numeric($cash) || $cash < 0) {
    respond(['success' => false, 'error' => 'Insufficient funds'], 400);
}

if ($cash + 0.00001 < $total) {
    respond([
        'success' => false,
        'error' => 'Insufficient funds',
        'total' => round($total, 2),
    ], 200);
}

$change = $cash - $total;

respond([
    'success' => true,
    'item' => $item,
    'price' => round($pricePer, 2),
    'quantity' => $quantity,
    'total' => round($total, 2),
    'cash' => round((float)$cash, 2),
    'change' => round($change, 2),
    'message' => 'Thank you! Transaction successful.',
]);



