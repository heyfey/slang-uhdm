interface pi #(parameter int W = 6); logic [W-1:0] v; endinterface
module a(pi p); localparam int X = p.W; logic [X-1:0] r; assign r = p.v; endmodule
module top; endmodule
