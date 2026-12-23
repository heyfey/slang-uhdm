interface ty; logic [3:0] q; endinterface
interface fi(ty t); logic [3:0] d; endinterface
module a(fi p); logic [3:0] r; assign r = p.d; endmodule
module top; endmodule
