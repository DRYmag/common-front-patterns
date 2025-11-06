const { NxAppWebpackPlugin } = require('@nx/webpack/app-plugin');
const { join } = require('path');
const HtmlWebpackPlugin = require('html-webpack-plugin');
const CopyWebpackPlugin = require('copy-webpack-plugin');

module.exports = {
    output: {
        path: join(__dirname, '../../dist/apps/backbone'),
        clean: true,
    },
    resolve: {
        extensions: ['.coffee', '.js', '.json'],
    },
    module: {
        rules: [
            {
                test: /\.coffee$/,
                use: [
                    {
                        loader: 'coffee-loader',
                        options: {
                            transpile: {
                                presets: ['@babel/preset-env'],
                            },
                        },
                    },
                ],
            },
        ],
    },
    plugins: [
        new NxAppWebpackPlugin({
            target: 'web',
            compiler: 'tsc',
            main: './src/main.coffee',
            tsConfig: './tsconfig.app.json',
            assets: ['./src/assets', './src/favicon.ico'],
            index: './src/index.html',
            styles: ['./src/styles.css'],
            outputHashing: process.env['NODE_ENV'] === 'production' ? 'all' : 'none',
            optimization: process.env['NODE_ENV'] === 'production',
        }),
    ],
};


