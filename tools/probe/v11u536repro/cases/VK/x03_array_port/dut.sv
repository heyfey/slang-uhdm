interface ta; logic [3:0] q; endinterface
interface fi(ta t [2]); logic [3:0] d; assign d = t[0].q ^ t[1].q; endinterface
module top; endmodule
