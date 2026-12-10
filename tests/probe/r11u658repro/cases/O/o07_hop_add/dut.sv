module sync #(parameter int NumCopies = 1) ();
endmodule
module dut;
  typedef enum int {A0, A1, A2, N} e_t; localparam int L = N;
  sync #(.NumCopies(L+2)) u ();
endmodule
