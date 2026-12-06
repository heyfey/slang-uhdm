module dut(output logic [63:0] o);
  time a [2][2] = '{'{4'h1, 4'h2}, '{4'h3, 4'h4}};
  assign o = 0;
endmodule
