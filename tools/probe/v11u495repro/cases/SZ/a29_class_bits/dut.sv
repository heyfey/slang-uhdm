package a29_pkg;
  class K #(type T = int, int N = 2);
    logic [3:0] u1 [$bits(T)];
    logic [3:0] u2 [$bits(int)/8];
    logic [3:0] u3 [N*$bits(byte)];
    localparam int LB = $bits(T) / 4;
    logic [3:0] u4 [LB];
    logic [3:0] u5 [$clog2(N)+1];
    logic [3:0] u6 [N > 1 ? 3 : 4];
  endclass
  class J;
    logic [3:0] v1 [$bits(shortint)];
  endclass
endpackage
module a29_class_bits ();
  import a29_pkg::*;
  K #(byte, 4) k;
  J j;
endmodule
