interface ta; logic [3:0] q; endinterface
interface fi(ta t); logic [3:0] d; assign d = t.q; endinterface
module user; ta tt(); fi f(tt); endmodule
module top; endmodule
