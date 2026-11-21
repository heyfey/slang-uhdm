package p;
  parameter int P = 3'b101;
endpackage
module top(output int o);
  assign o = p::P;
endmodule
