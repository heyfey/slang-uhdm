module dut (output logic [99:0] o);
  typedef logic [99:0] wt [3];
  wt v;
  assign v = '{1, 2, 3};
  assign o = v[2];
endmodule
