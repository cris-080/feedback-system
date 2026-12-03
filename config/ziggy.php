<?php

return [
    'groups' => [
        'public' => [
            'feedback.*',
            'login',
            'password.*',
            'two-factor.*',
        ],
        'admin' => [
            '*', // Admins get access to all routes
        ],
    ],
];