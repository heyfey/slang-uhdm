package p;
  logic [3:0] pv;
endpackage
module top(input a, output [3:0] z);
  assign z = p::pv;
endmodule
