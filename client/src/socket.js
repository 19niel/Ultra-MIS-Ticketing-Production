import { io } from "socket.io-client";

// We use the base IP, but tell it the subfolder path


// export const socket = io("http://192.168.3.12", {
export const socket = io("http://localhost:5001", {
  //export const socket = io("http://localhost", {
  path: "/mis-ticketing/socket.io", // This MUST match your Apache proxy path
  withCredentials: true,
  transports: ["polling", "websocket"], // Force polling first to bypass some proxy blocks
  reconnection: true,
  reconnectionAttempts: Infinity,
  reconnectionDelay: 1000,
});