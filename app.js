const http = require('http');

const server = http.createServer((req, res) => {
    res.writeHead(200, {
        'Content-Type': 'text/html'
    });

    res.end(`
        <html>
            <head><title>Secure Pipeline Application</title></head>
            <body>
                <h1>Welcome to Secure Pipeline</h1>
                <p>Application is running successfully.</p>
            </body>
        </html>
    `);
});

server.listen(3000, '0.0.0.0', () => {
    console.log('Application running on port 3000');
});
