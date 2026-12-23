module sync #(parameter int NumCopies = 1) ();
endmodule
module dut #(parameter bit EN = 1);
  typedef enum int {A0, A1, A2, N} e_t;
  if (EN) begin : gi
    sync #(.NumCopies(N+'h2)) u ();
  end
endmodule
