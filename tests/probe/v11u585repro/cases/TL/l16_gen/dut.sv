`timescale 1ns/1ps
module top(output wire [7:0] o); if (1) begin : g wire [7:0] w = 6ns; assign o = w; end endmodule
