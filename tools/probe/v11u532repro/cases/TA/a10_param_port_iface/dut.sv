interface pi #(parameter W = 4)(input logic [W-1:0] x); logic [W-1:0] v; assign v = x; endinterface
module a(pi p); logic [3:0] r; assign r = p.v; endmodule
module top; endmodule
