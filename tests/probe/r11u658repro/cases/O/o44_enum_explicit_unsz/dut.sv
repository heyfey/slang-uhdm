module sync #(parameter int NumCopies = 1) ();
endmodule
module dut;
  typedef enum int {A0 = 'h1, A1 = 'h3, N = 'h5} e_t;
  sync #(.NumCopies(N+2)) u ();
endmodule
