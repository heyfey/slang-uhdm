package p;
  localparam R = 'h80000000;
endpackage
module top(output wire [39:0] o1, o2);
  import p::*;
  localparam L = 'h80000000;
  assign o1 = p::R;
  assign o2 = L;
endmodule
