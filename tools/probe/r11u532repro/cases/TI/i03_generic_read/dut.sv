interface bi; logic v; endinterface
module a(interface p);
  logic r;
  assign r = p.v;
endmodule
module top; endmodule
