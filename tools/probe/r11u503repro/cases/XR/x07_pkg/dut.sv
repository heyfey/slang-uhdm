package p;
  parameter int A = 9;
  parameter int B = A ^ 4;
endpackage
module top(output int o);
  assign o = p::B;
endmodule
