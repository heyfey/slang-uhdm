interface ta; logic [3:0] q; endinterface
interface fi(t); interface t; logic [3:0] d; assign d = t.q; endinterface
module top; endmodule
