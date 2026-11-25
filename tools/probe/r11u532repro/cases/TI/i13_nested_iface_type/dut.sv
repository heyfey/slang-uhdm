interface ty; typedef logic [3:0] t; endinterface
interface fi(ty types); typedef types.t t2; t2 d; modport m(input d); endinterface
module a(fi.m p); logic [3:0] r; assign r = p.d; endmodule
module top; endmodule
