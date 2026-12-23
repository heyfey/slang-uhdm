interface bi; logic [3:0] v; modport m(input .lo(v[1:0])); endinterface
module a(bi.m p); logic [1:0] r; assign r = p.lo; endmodule
module top; endmodule
