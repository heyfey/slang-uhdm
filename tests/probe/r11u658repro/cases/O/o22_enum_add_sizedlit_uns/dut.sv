module sync #(parameter int unsigned NumCopies = 1) ();
endmodule
module dut;
  typedef enum int {A0, A1, A2, N} e_t;
  sync #(.NumCopies(N+32'd2)) u ();
endmodule
