import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import cookieParser from "cookie-parser";
import http from "http";
import { Server } from "socket.io";

// Routes
import authRoutes from "./routes/admin/authRoutes.js";
import userRoutes from "./routes/admin/userRoutes.js";
import ticketRoutes from "./routes/admin/ticketRoutes.js";
import empTicketRoutes from "./routes/employee/empTicketRoutes.js";
import reportRoutes from "./routes/admin/reportRoutes.js";
import knowledgeRoutes from "./routes/admin/knowledgeRoutes.js";
import empKnowledgeRoutes from "./routes/employee/empKnowledgeRoutes.js";
import customizeRoutes from "./routes/admin/customizeRoutes.js";

dotenv.config();

const app = express();
const server = http.createServer(app);

// 🔌 Socket.IO setup
// Added the XAMPP IP and Localhost to allowed origins
const io = new Server(server, {
  path: "/mis-ticketing/socket.io", // Add this line
  cors: {
    origin: ["http://localhost", "http://127.0.0.1", "http://192.168.3.12", "http://localhost:5173"],
    //origin: "http://localhost:5173",
    methods: ["GET", "POST"],
    credentials: true,
  },
});

app.set("io", io);

// 🔒 CORS Configuration
// This allows your React app running on Apache (Port 80) to talk to this Express server
app.use(cors({
  origin: ["http://localhost", "http://127.0.0.1", "http://192.168.3.12", "http://localhost:5173"],
  //origin: "http://localhost:5173",

  credentials: true
}));

app.use(express.json());
app.use(cookieParser());

/**
 * 🚀 Routes Configuration
 * To match your Apache Proxy (ProxyPass /MIS-Ticketing/api), 
 * all routes below should ideally start with /api
 */

app.use("/api/auth", authRoutes); // Changed from /auth to /api/auth
app.use("/api/users", userRoutes);
app.use("/api/tickets", ticketRoutes);
app.use("/api/employee/tickets", empTicketRoutes);
app.use("/api/reports", reportRoutes);
app.use("/api/knowledge", knowledgeRoutes);
app.use("/api/employee/knowledge", empKnowledgeRoutes);
app.use("/api/customize", customizeRoutes);

// Health check for testing the proxy
app.get("/api/health", (req, res) => {
  res.json({
    status: "UP",
    message: "MIS-Ticketing API is running 🚀",
    database: process.env.DB_NAME
  });
});

// 🔔 Socket.IO connection
io.on("connection", (socket) => {
  console.log("🟢 Client connected:", socket.id);
  socket.on("disconnect", () => console.log("🔴 Client disconnected:", socket.id));
});

// Use the PORT from .env (which you set to 5000)
const PORT = process.env.PORT || 3000;

server.listen(PORT, () => {

  console.log(`Server running on http://192.168.3.12:${PORT}`);
});