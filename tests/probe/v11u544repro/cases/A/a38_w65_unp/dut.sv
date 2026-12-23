module dut #(parameter int P = 2) (output logic [64:0] o);
  typedef logic [64:0] wt [3];
  wt v;
  assign v = '{P, P + 1, 3};
  assign o = v[2];
endmodule
