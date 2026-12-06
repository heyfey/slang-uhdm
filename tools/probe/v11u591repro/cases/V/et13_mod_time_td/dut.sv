module dut(output logic [63:0] o);
  typedef time t_t;
  t_t a [2] = '{4'h1, 4'h2};
  assign o = 0;
endmodule
