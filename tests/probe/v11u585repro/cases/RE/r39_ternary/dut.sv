module top(output wire [7:0] o); wire [7:0] w = 1 ? 2.5 : 3.5; assign o = w; endmodule
