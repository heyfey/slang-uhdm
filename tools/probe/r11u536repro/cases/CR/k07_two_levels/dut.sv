interface ty; logic [3:0] q; endinterface
interface fi(ty t); logic [3:0] d; assign d = t.q; endinterface
interface fo(fi f); logic [3:0] e; assign e = f.d; endinterface
module top; endmodule
