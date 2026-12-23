package p;
  parameter logic [2:0] A = 3'h1;
endpackage
module top(output int o);
  parameter P = p::A;
  assign o = P;
endmodule
