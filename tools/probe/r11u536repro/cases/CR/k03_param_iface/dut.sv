interface ty #(parameter int W = 2); logic [W-1:0] q; endinterface
interface fi(ty t); logic [1:0] d; assign d = t.q; endinterface
module a(fi p); logic [1:0] r; assign r = p.d; endmodule
module top; endmodule
