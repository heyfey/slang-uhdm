interface ty; logic [3:0] q; endinterface
interface fi(input logic clk, ty t); logic [3:0] d; endinterface
module a(input logic c, fi p); logic [3:0] r; assign r = p.d; endmodule
module top; endmodule
