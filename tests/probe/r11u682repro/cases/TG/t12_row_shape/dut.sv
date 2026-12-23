module top (input logic [79:0] pf, output logic [79:0] of);
  typedef logic [4:0][7:0] sheet_t;
  sheet_t phase2_in [2];
  assign phase2_in[0] = pf[39:0];
  assign phase2_in[1] = pf[79:40];
  for (genvar x = 0; x < 1; x++) begin : g_chi_w
    sheet_t sheet0[2];
  end
  assign of = {phase2_in[1], phase2_in[0]};
endmodule
