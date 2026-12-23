package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B;
endmodule
