`timescale 1ns/1ps
module top(output wire [7:0] o, p); wire [7:0] w = 3ns, v = 4ns; assign o = w; assign p = v; endmodule
