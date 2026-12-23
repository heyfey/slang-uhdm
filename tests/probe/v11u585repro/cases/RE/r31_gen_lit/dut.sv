module top(output wire [7:0] o); for (genvar i=0;i<1;i++) begin : g wire [7:0] w = 7.5; assign o = w; end endmodule
