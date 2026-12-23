module dut #(parameter int S = 1) (output logic [7:0] o);
  typedef logic [7:0] row_t [2];
  typedef row_t tab_t;
  tab_t t;
  assign t = '{S, S + 1};
  assign o = t[1];
endmodule
