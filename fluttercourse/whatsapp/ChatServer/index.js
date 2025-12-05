const express = require("express");
var http = require("http");
const { Socket } = require("socket.io");
const app =express();
const port = process.env.PORT || 5000;
var server = http.createServer(app);
var io = require("socket.io")(server,{
    cors:{
        origin:"*"
    }
});
//midleewre
app.use(express.json());
var clients = {};
io.on("connection",(socket)=>{
    console.log("connected");
    console.log(socket.id,"has join");
//     socket.on("signin",(id)=>{
//         console.log(id);
//         clients[id] = socket;
//         console.log(clients);
//     });
//     socket.on("message",(msg)=>{
//    const { message, sourceId, targetId } = msg;
//     });
//     console.log('Message received:', message);
//     console.log('SourceId:', sourceId);
//     console.log('TargetId:', targetId);
// });
socket.on('message', (data) => {
    const { message, sourceId, targetId } = data;
    console.log('Message received:', message);
    console.log('SourceId:', sourceId);
    console.log('TargetId:', targetId);
    let targetSocketId = msg.targetId;
    if(clients[targetId]) clients[targetId].emit("message",msg);

    // You can then emit it to the target client or store in a database
    io.to(targetId).emit('newMessage', { message, sourceId, targetId });
  });

  socket.on('message', (msg) => {
    console.log('user disconnected');
   
  });
});
server.listen(port, "0.0.0.0",()=>{
    console.log("server started");
 });
// const express = require("express");
// var http = require("http");
// const app = express();
// const port = process.env.PORT || 5000;

// var server = http.createServer(app);
// var io = require("socket.io")(server, {
//   cors: {
//     origin: "*",  // Allow cross-origin requests
//   },
// });

// // Middleware
// app.use(express.json());

// var clients = {};  // Store client connections based on user IDs

// // Socket.io connection
// io.on("connection", (socket) => {
//   console.log("Connected:", socket.id);

//   // Handle user sign-in and store socket
//   socket.on("signin", (id) => {
//     console.log("User signed in with ID:", id);
//     clients[id] = socket.id;  // Map user ID to the socket ID
//     console.log("Clients:", clients);
//   });

//   // Handle message sending
//   socket.on("message", (msg) => {
//     const { message, sourceId, targetId } = msg;
//     console.log('Message received:', message);
//     console.log('SourceId:', sourceId);
//     console.log('TargetId:', targetId);
//     const targetSocketId = clients[targetId];
//     clients[targetId].emit("message",msg);
//     // Send the message to the target user if they're connected
//     if (targetSocketId) {
//       io.to(targetSocketId).emit('newMessage', { message, sourceId, targetId });
//     } else {
//       console.log("Target user is not connected");
//     }
//   });

//   // Handle user disconnect
//   socket.on('disconnect', () => {
//     console.log('User disconnected:', socket.id);
   

//     // Remove the disconnected user from clients
//     for (let id in clients) {
//       if (clients[id] === socket.id) {
//         delete clients[id];
//         break;
//       }
//     }
//     console.log("Updated Clients:", clients);
//   });
// });

// // Start the server
// server.listen(port, "0.0.0.0", () => {
//   console.log("Server started on port", port);
// });
