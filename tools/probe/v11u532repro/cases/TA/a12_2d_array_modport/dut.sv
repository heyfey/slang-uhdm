interface bi; logic v; modport m(input v); endinterface
module a(bi.m p[2][3]); logic r; assign r = p[1][2].v; endmodule
module top; endmodule
