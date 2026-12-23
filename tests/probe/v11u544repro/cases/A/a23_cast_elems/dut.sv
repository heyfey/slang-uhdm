module dut #(parameter int P = 2) (output logic [3:0][7:0] w);
  typedef logic [7:0] b_t;
  assign w = '{b_t'(P), 8'(P + 1), signed'(P), unsigned'(P)};
endmodule
