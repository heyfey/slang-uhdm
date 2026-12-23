package b;
  parameter int B = a::A;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = 1;
endmodule
