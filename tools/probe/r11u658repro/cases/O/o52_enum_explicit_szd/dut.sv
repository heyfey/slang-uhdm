module sync #(parameter int NumCopies = 1) ();
endmodule
module dut;
  typedef enum logic [3:0] {A0, A1, A2, N = 4'd3} e_t;
  sync #(.NumCopies(N+2)) u ();
endmodule
