module dut #(parameter int unsigned S = 3) (output logic [7:0] o0, o3);
  typedef logic [7:0] t_t [4];
  t_t P;
  assign P = '{8'(S), 8'(S + 1), 8'(S + 2), 8'(S + 3)};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
