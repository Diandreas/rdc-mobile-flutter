<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization');

// Handle preflight requests
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit();
}

$request_uri = $_SERVER['REQUEST_URI'];
$path = parse_url($request_uri, PHP_URL_PATH);

// Remove /api/v1 prefix
$path = str_replace('/api/v1', '', $path);

// Mock data
$mockData = [
    'test' => [
        'success' => true,
        'message' => 'API Test Successful',
        'data' => ['status' => 'connected', 'timestamp' => date('Y-m-d H:i:s')]
    ],
    'home' => [
        'success' => true,
        'data' => [
            'featured_speeches' => [
                [
                    'id' => 1,
                    'title' => 'Discours sur la paix',
                    'date' => '2024-01-15',
                    'location' => 'Bangui',
                    'excerpt' => 'Un discours important sur la paix et la réconciliation...'
                ]
            ],
            'latest_news' => [
                [
                    'id' => 1,
                    'title' => 'Nouvelle politique économique',
                    'excerpt' => 'Le président annonce de nouvelles mesures...',
                    'published_at' => '2024-01-20'
                ]
            ],
            'featured_quotes' => [
                [
                    'id' => 1,
                    'text' => 'La paix est le fondement du développement',
                    'author' => 'Faustin Archange Touadéra'
                ]
            ]
        ]
    ],
    'speeches' => [
        'success' => true,
        'data' => [
            [
                'id' => 1,
                'title' => 'Discours d\'investiture',
                'date' => '2024-01-01',
                'location' => 'Palais de la République',
                'excerpt' => 'Discours d\'investiture du président...',
                'content' => 'Contenu complet du discours...'
            ],
            [
                'id' => 2,
                'title' => 'Message à la nation',
                'date' => '2024-01-15',
                'location' => 'Bangui',
                'excerpt' => 'Message important à la nation...',
                'content' => 'Contenu du message...'
            ]
        ],
        'current_page' => 1,
        'last_page' => 1,
        'total' => 2
    ],
    'news' => [
        'success' => true,
        'data' => [
            [
                'id' => 1,
                'title' => 'Nouvelle politique économique',
                'excerpt' => 'Le président annonce de nouvelles mesures économiques...',
                'content' => 'Contenu complet de l\'actualité...',
                'published_at' => '2024-01-20',
                'featured' => true
            ]
        ],
        'current_page' => 1,
        'last_page' => 1,
        'total' => 1
    ],
    'videos' => [
        'success' => true,
        'data' => [
            [
                'id' => 1,
                'title' => 'Interview présidentielle',
                'description' => 'Interview exclusive du président...',
                'video_url' => 'https://example.com/video1.mp4',
                'thumbnail_url' => 'https://via.placeholder.com/300x200/003f7f/ffffff?text=Video1',
                'duration' => '15:30',
                'published_at' => '2024-01-18'
            ]
        ],
        'current_page' => 1,
        'last_page' => 1,
        'total' => 1
    ],
    'photos' => [
        'success' => true,
        'data' => [
            [
                'id' => 1,
                'title' => 'Cérémonie officielle',
                'description' => 'Photo de la cérémonie officielle...',
                'image_url' => 'https://via.placeholder.com/400x300/003f7f/ffffff?text=Photo1',
                'caption' => 'Le président lors de la cérémonie',
                'taken_at' => '2024-01-15'
            ]
        ],
        'current_page' => 1,
        'last_page' => 1,
        'total' => 1
    ],
    'quotes' => [
        'success' => true,
        'data' => [
            [
                'id' => 1,
                'text' => 'La paix est le fondement du développement',
                'author' => 'Faustin Archange Touadéra',
                'context' => 'Discours sur la réconciliation',
                'featured' => true
            ],
            [
                'id' => 2,
                'text' => 'L\'unité fait la force',
                'author' => 'Faustin Archange Touadéra',
                'context' => 'Message à la nation',
                'featured' => false
            ]
        ],
        'current_page' => 1,
        'last_page' => 1,
        'total' => 2
    ],
    'biographies' => [
        'success' => true,
        'data' => [
            [
                'id' => 1,
                'title' => 'Biographie officielle',
                'content' => 'Faustin Archange Touadéra est né le...',
                'summary' => 'Président de la République Centrafricaine depuis 2016...',
                'image_url' => 'https://via.placeholder.com/300x400/003f7f/ffffff?text=FAT'
            ]
        ]
    ],
    'stats' => [
        'success' => true,
        'data' => [
            'total_speeches' => 25,
            'total_news' => 150,
            'total_videos' => 45,
            'total_photos' => 200,
            'total_quotes' => 30,
            'total_categories' => 8,
            'last_update' => date('Y-m-d H:i:s')
        ]
    ]
];

// Route handling
switch ($path) {
    case '/test':
        echo json_encode($mockData['test']);
        break;
        
    case '/home':
        echo json_encode($mockData['home']);
        break;
        
    case '/speeches':
        echo json_encode($mockData['speeches']);
        break;
        
    case '/news':
        echo json_encode($mockData['news']);
        break;
        
    case '/videos':
        echo json_encode($mockData['videos']);
        break;
        
    case '/photos':
        echo json_encode($mockData['photos']);
        break;
        
    case '/quotes':
        echo json_encode($mockData['quotes']);
        break;
        
    case '/biographies':
        echo json_encode($mockData['biographies']);
        break;
        
    case '/stats':
        echo json_encode($mockData['stats']);
        break;
        
    default:
        http_response_code(404);
        echo json_encode([
            'success' => false,
            'message' => 'Endpoint not found',
            'data' => null
        ]);
        break;
}
?>

