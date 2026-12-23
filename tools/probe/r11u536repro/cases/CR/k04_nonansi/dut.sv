interface ty; logic [3:0] q; endinterface
interface fi(t); ty t; logic [3:0] d; assign d = t.q; endinterface
module a(fi p); logic [3:0] r; assign r = p.d; endmodule
module top; endmodule
