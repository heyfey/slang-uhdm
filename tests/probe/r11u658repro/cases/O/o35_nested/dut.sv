module leaf #(parameter int K = 1) ();
endmodule
module sync #(parameter int NumCopies = 1) ();
  typedef enum int {B0, B1, M} f_t;
  leaf #(.K(M+NumCopies)) l ();
endmodule
module dut;
  typedef enum int {A0, A1, A2, N} e_t;
  sync #(.NumCopies(N+2)) u1 ();
  sync u2 ();
endmodule
