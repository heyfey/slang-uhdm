module top(output wire [7:0] o); localparam real GR = 6.5; if (1) begin : g wire [7:0] w = GR; assign o = w; end endmodule
