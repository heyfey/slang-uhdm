interface ty; logic [3:0] q; endinterface
interface fi(ty t); logic [3:0] d; assign d = t.q; endinterface
interface outer; ty tt(); fi f(tt); logic [3:0] o; assign o = f.d; endinterface
module a(outer p); logic [3:0] r; assign r = p.o; endmodule
module top; endmodule
