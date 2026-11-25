interface pi #(parameter type T = logic [7:0]); T v; endinterface
module a(pi p); logic [7:0] r; assign r = p.v; endmodule
module top; endmodule
