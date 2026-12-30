package p;
  parameter P = 3'b111;
endpackage
module top;
  import p::*;
  wire [P:0] w;
endmodule
