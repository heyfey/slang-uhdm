interface ty; logic [3:0] q; endinterface
interface fi(ty t); logic [3:0] d; assign d = t.q; endinterface
module top; ty u(); fi v(u); logic [3:0] w; assign w = v.d; endmodule
