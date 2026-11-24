interface bi; logic v; modport m(input v); endinterface
module a(bi.m p, input logic [3:0] d [2], e);
  logic r;
endmodule
module top; endmodule
