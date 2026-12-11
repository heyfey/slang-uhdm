module dut(output logic [31:0] o);
  typedef logic [7:0] word_t;
  typedef word_t [1:0] pair_t;
  typedef pair_t [1:0][1:0] entry_t;
  entry_t e;
endmodule
