package p;
  typedef enum int {A0, A1, A2, N} e_t;
endpackage
module sync #(parameter int NumCopies = 1) ();
endmodule
module dut import p::*; ();
  sync #(.NumCopies(N+2)) u ();
endmodule
