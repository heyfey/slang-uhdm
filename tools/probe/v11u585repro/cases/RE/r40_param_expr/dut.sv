module top(output wire [7:0] o); localparam real R = 1.0 + 1.5; wire [7:0] w = R; assign o = w; endmodule
