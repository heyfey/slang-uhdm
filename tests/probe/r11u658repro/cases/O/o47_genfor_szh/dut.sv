module sync #(parameter int NumCopies = 1) ();
endmodule
module dut;
  typedef enum int {A0, A1, A2, N} e_t;
  for (genvar g = 0; g < 3; g++) begin : gf
    sync #(.NumCopies(N+32'h2)) u ();
  end
endmodule
