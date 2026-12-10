module sync #(parameter int NumCopies = 1) ();
endmodule
module mid;
  typedef enum int {A0, A1, A2, N} e_t;
  sync #(.NumCopies(N+2)) u ();
endmodule
module dut;
  for (genvar g = 0; g < 3; g++) begin : gf
    mid m ();
  end
endmodule
