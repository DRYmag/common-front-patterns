const { composePlugins, withNx, withWeb } = require('@nx/webpack');
const path = require('path');

module.exports = composePlugins(
    withNx(),
    withWeb({
        stylePreprocessorOptions: {
            includePaths: [],
        },
    }),
    (config) => {
        // Ensure module.rules exists
        config.module = config.module || {};
        config.module.rules = config.module.rules || [];

        // Add Elm loader
        config.module.rules.push({
            test: /\.elm$/,
            exclude: [/elm-stuff/, /node_modules/],
            use: [
                {
                    loader: 'elm-webpack-loader',
                    options: {
                        cwd: path.resolve(__dirname),
                        optimize: config.mode === 'production',
                        debug: config.mode !== 'production',
                    },
                },
            ],
        });

        // Prevent webpack from using Elm's own HMR
        config.resolve = config.resolve || {};
        config.resolve.extensions = [
            ...(config.resolve.extensions || []),
            '.elm',
        ];

        return config;
    }
);

