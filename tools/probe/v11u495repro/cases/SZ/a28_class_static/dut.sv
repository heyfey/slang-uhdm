module a28_class_static ();
  localparam int L = 3;
  class K #(type T = int, int N = 2);
    T a [N];
    static int s [N+1];
    logic [3:0] u [$bits(T)/8];
  endclass
  K #(byte, 3) k;
endmodule
