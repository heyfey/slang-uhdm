`timescale 1ns/1ps
module top(output wire [63:0] o); typedef time tt; wire tt w = 9ns; assign o = w; endmodule
