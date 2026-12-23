interface bi; logic v; modport m(output v); endinterface
module a(bi.m p); endmodule
module b(bi.m p, bi.m q); endmodule
module top; endmodule
