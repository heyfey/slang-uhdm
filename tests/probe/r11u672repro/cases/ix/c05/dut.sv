module dut(output logic [7:0] x);
  string s;
  always_comb x = s.len[3:0];
endmodule
