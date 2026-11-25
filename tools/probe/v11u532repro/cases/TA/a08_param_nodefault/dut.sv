interface pi #(parameter int W); logic [W-1:0] v; endinterface
module a(pi p); logic r; assign r = p.v[0]; endmodule
module top; endmodule
