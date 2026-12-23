package p;
  parameter logic [2:0] A = 3'h1;
endpackage
module top(output int o);
  import p::A;
  parameter P = A;
  assign o = P;
endmodule
