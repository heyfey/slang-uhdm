interface ta; logic [3:0] q; endinterface
interface fi(ta t); logic [3:0] d; assign d = t.q; modport m(input d); endinterface
module a(fi.m p, ta x); logic [3:0] r; assign r = p.d ^ x.q; endmodule
module top; ta tt(); fi f(tt); a u(.p(f), .x(tt)); endmodule
