module top(input logic [31:0] w, output logic [31:0] q);
  typedef logic [7:0] zz_t;
  typedef zz_t [1:0] mm_t;
  typedef mm_t [1:0] aa_t;
  aa_t x;
  assign x = w;
  assign q = x;
endmodule
