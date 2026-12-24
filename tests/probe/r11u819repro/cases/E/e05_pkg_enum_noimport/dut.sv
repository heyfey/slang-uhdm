package p;
  typedef enum logic [10:0] {A = 8'h2 << 3, B = 3} k_e;
endpackage
module top;
  p::k_e k;
endmodule
