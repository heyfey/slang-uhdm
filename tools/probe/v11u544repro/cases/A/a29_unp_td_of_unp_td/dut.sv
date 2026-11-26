module dut (output logic [3:0] o);
  typedef logic [3:0] row_t [2];
  typedef row_t tab_t [2];
  tab_t c;
  assign c = '{'{4'd1, 4'd2}, '{4'd3, 4'd4}};
  assign o = c[1][1];
endmodule
