package b;
  import a::A;
  export a::A;
  parameter int B = 2;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B;
endmodule
