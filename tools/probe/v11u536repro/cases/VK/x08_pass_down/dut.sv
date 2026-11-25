interface ta; logic [3:0] q; endinterface
interface inner(ta t); logic [3:0] e; assign e = t.q; endinterface
interface fi(ta t); inner in(t); logic [3:0] d; assign d = in.e; endinterface
module top; endmodule
