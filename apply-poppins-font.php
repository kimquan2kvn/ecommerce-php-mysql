<?php
// Script to add Poppins global CSS to all main PHP files
$files = [
    'my-cart.php',
    'login.php', 
    'signup.php',
    'product-details.php',
    'my-account.php',
    'my-cart.php',
    'bill-ship-addresses.php',
    'checkout.php',
    'my-orders.php',
    'my-wishlist.php',
    'category.php',
    'search-result.php',
    'contact-us.php',
    'about-us.php'
];

$cssLink = "\t\t<!-- Poppins Global Font CSS -->\n\t\t<link rel=\"stylesheet\" href=\"css/poppins-global.css\">\n";

foreach ($files as $file) {
    if (file_exists($file)) {
        $content = file_get_contents($file);
        
        // Check if Poppins CSS is already added
        if (strpos($content, 'poppins-global.css') === false) {
            // Find the closing </head> tag and add CSS before it
            $content = str_replace('</head>', $cssLink . "\t</head>", $content);
            
            // Write back to file
            file_put_contents($file, $content);
            echo "Added Poppins CSS to: $file\n";
        } else {
            echo "Poppins CSS already exists in: $file\n";
        }
    } else {
        echo "File not found: $file\n";
    }
}

echo "Poppins font application completed!\n";
?>
