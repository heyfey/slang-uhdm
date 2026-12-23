program prg;
  localparam logic [7:0] T [3] = '{default: 8'h5A};
endprogram
module dut(output logic [7:0] o);
  prg p();
  assign o = 8'h0;
endmodule
