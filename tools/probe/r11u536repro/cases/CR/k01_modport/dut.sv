interface ty; logic [3:0] q; modport mp(input q); endinterface
interface fi(ty.mp t); logic [3:0] d; assign d = t.q; modport m(input d); endinterface
module a(fi.m p); logic [3:0] r; assign r = p.d; endmodule
module top; endmodule
