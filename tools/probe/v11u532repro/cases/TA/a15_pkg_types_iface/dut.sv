package pk; typedef logic [5:0] t6; endpackage
interface fi import pk::*; (input t6 x); t6 d; assign d = x; modport m(input d); endinterface
module a(fi.m p); pk::t6 r; assign r = p.d; endmodule
module top; endmodule
