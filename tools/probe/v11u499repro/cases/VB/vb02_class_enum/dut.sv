class K;
  typedef enum {X, Y} e;
endclass
module top (output int o);
  localparam int N = $bits(K::e);
  assign o = N;
endmodule
