`timescale 1ns/1ps
module c(output wire [7:0] o); wire [7:0] w = 12ns; assign o = w; endmodule
module top(output wire [7:0] o); c u(.o(o)); endmodule
