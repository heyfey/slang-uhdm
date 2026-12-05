`timescale 1ns/1ps
module top(output wire [63:0] o); wire time w = 9ns, v = 3ns; assign o = w + v; endmodule
