interface ta; logic [3:0] q; modport mp(input q); endinterface
interface fi(ta t, interface g, ta.mp w); logic [3:0] d; assign d = t.q | w.q; endinterface
module top; endmodule
