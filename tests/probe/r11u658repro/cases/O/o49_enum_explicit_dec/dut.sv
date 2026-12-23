module sync #(parameter int NumCopies = 1) ();
endmodule
module dut;
  typedef enum int {A0, A1, A2, N = 3} e_t;
  sync #(.NumCopies(N+2)) u ();
endmodule
