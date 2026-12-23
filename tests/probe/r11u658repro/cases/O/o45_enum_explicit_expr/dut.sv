module sync #(parameter int NumCopies = 1) ();
endmodule
module dut;
  typedef enum int {A0 = 1, A1 = 3, N = 2+3} e_t;
  sync #(.NumCopies(N+2)) u ();
endmodule
