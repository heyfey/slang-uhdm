module sync #(parameter int NumCopies = 1) ();
endmodule
module dut;
  typedef enum logic [3:0] {A0 = 4'h1, A1 = 4'h3, N = 4'h5} e_t;
  sync #(.NumCopies(N+2)) u ();
endmodule
