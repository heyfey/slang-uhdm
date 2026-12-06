program prg;
  time a [2] = '{4'h1, 4'h2};
endprogram
module dut(output logic [63:0] o);
  prg p();
  assign o = 0;
endmodule
