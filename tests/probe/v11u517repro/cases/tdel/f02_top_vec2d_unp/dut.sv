module top #(parameter int W = 8) (input logic [2*5*W-1:0] pf, output logic [2*5*W-1:0] of);
  localparam int Share = 2;
  typedef logic [4:0][W-1:0] sheet_t;
  sheet_t ph [Share];
  always_comb for (int s = 0; s < Share; s++) ph[s] = pf[s*5*W +: 5*W];
  always_comb for (int s = 0; s < Share; s++) of[s*5*W +: 5*W] = ph[s];
endmodule
