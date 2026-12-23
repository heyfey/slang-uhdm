interface fi(interface t); logic [3:0] d; modport m(input d); endinterface
module a(fi.m p); logic [3:0] r; assign r = p.d; endmodule
module top; endmodule
